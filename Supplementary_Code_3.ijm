run("Set Scale...", "distance=3.0618 known=1 unit=µm global");
run("Duplicate...", " ");
setThreshold(0, 125);
setOption("BlackBackground", false);
run("Convert to Mask");
run("Morphological Filters", "operation=Closing element=Disk radius=5");
run("Invert LUTs");
run("Analyze Particles...", "size=500-Infinity show=Outlines display clear overlay");

run("Set Scale...", "distance=3.0618 known=1 unit=µm global");
run("Duplicate...", " ");
setThreshold(0, 100);
setOption("BlackBackground", false);
run("Convert to Mask");
run("Morphological Filters", "operation=Opening element=Disk radius=10");
run("Analyze Particles...", "size=500-Infinity show=Outlines display clear overlay");