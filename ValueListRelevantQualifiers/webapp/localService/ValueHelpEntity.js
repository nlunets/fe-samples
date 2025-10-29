var aMockData = [];
for (var i = 0; i < 50; i++) {
    const isActive = i % 2 === 0 ? "X" : " ";
	aMockData.push({
		KeyProp: "Value" + i,
		Description: isActive === "X" ? "Active Item " + i : "Inactive Item " + i,
		IsActive: isActive,
	});
}
module.exports = aMockData;
