service Service {
  @odata.draft.enabled
  entity RootEntity {
    key ID                  : Integer  @Core.Computed  @title                             : 'Identifier';
        TitleProperty       : String   @title: 'Title';
        DescriptionProperty : String   @title: 'Description';
        NameProperty        : String   @title: 'Name';
        PropertyWithValueHelp : String  @title: 'With Value Help' @Common.ValueListRelevantQualifiers: [{$edmJson: {$If: [
          {$Eq: [
            {$Path: 'ShowOnlyActive'},
            true
          ]},
          {$String: 'OnlyActive'},
          {$String: 'AllOfThem'}
        ]}}];
        ShowOnlyActive: Boolean @title: 'Is Currently Active';
        footer              : String   @title: 'Quarter';
        unit                : String   @title: 'Unit of Measure';
        kpivalue            : Integer  @title: 'Value';
        scale               : String   @title: 'Scale';
        color               : String   @title: 'Color';
        trend               : String   @title: 'Trend';
  }

  entity ValueHelpEntity {
    key KeyProp     : String(1)  @title: 'Value Help Key';
    @Core.Immutable
    Description : String(20) @title: 'Value Help Description';
    IsActive : String(1)  @title: 'Filter Value';
  }

  annotate RootEntity with
  @(
    UI                                       : {
      PresentationVariant           : {Visualizations: ['@UI.LineItem']},
      SelectionFields               : [ID, PropertyWithValueHelp],
      HeaderInfo                    : {
        TypeName      : 'Root Entity',
        TypeNamePlural: 'Root Entities',
        Title         : {
          $Type: 'UI.DataField',
          Value: TitleProperty
        },
        Description   : {
          $Type: 'UI.DataField',
          Value: DescriptionProperty
        }
      },
      Facets                        : [
        {
          $Type : 'UI.ReferenceFacet',
          Label : 'General Information',
          Target: '@UI.FieldGroup#GeneralInformation',
        }
      ],
      FieldGroup #GeneralInformation: {
        $Type: 'UI.FieldGroupType',
        Label: 'General Information',
        Data : [
          {
            $Type: 'UI.DataField',
            Value: TitleProperty,
          },
          {
            $Type: 'UI.DataField',
            Value: NameProperty,
          },
          {
            $Type: 'UI.DataField',
            Value: ShowOnlyActive
          },
          {
            $Type: 'UI.DataField',
            Value: PropertyWithValueHelp
          },
        ],
      },
      LineItem                      : [
        {Value: ID},
        {Value: TitleProperty},
        {Value: DescriptionProperty},
        {Value: NameProperty}
      ]
    },
    Capabilities.DeleteRestrictions.Deletable: false
  ) {
    PropertyWithValueHelp @(Common: {
      ValueList: {
        Label         : 'Only Inactive Values (default)',
        CollectionPath: 'ValueHelpEntity',
        Parameters    : [
          {
            $Type            : 'Common.ValueListParameterInOut',
            LocalDataProperty: PropertyWithValueHelp,
            ValueListProperty: 'KeyProp'
          },
          {
            $Type            : 'Common.ValueListParameterDisplayOnly',
            ValueListProperty: 'Description'
          },
          {
            $Type : 'Common.ValueListParameterConstant',
            Constant: ' ',
            ValueListProperty : 'IsActive'
          }
        ]
     },
     ValueList#OnlyActive : {
         $Type : 'Common.ValueListType',
          Label: 'Only Active Values',
          CollectionPath: 'ValueHelpEntity',
          Parameters: [
            {
              $Type : 'Common.ValueListParameterInOut',
              LocalDataProperty : PropertyWithValueHelp,
              ValueListProperty : 'KeyProp'
            },
            {
              $Type : 'Common.ValueListParameterDisplayOnly',
              ValueListProperty : 'Description'
            },
            {
              $Type : 'Common.ValueListParameterConstant',
              Constant: 'X',
              ValueListProperty : 'IsActive'
            }
          ]
     },
     ValueList#AllOfThem : {
         $Type : 'Common.ValueListType',
         Label: 'All Values',
          CollectionPath: 'ValueHelpEntity',
          Parameters: [
            {
              $Type : 'Common.ValueListParameterInOut',
              LocalDataProperty : PropertyWithValueHelp,
              ValueListProperty : 'KeyProp'
            },
            {
              $Type : 'Common.ValueListParameterDisplayOnly',
              ValueListProperty : 'Description'
            }
          ]
     },
    });
  }
}
