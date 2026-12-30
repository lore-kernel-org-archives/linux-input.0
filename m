Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647780;
	b=X8IUunYVYFaGQ+L0t4bBSqakRwn8hYO8+4S2x+WU6unSDwOCGRVQ52IEqu6cmNYZv5NS
	 hlLoK3GqFAcGpJ3RreZ4oXwSk/7BmU/fDmIkS8y1u1qjMRNMnYhCCrxtNS7WxU411Dwcq
	 p96q1rgJ5M0OdzILg0NtjfCrkcrRGgoJJBzXum+VQ1RyTm5c/bbaUscsRnAOPw/itaXO4
	 unEc6q7OJYbHg2E3JtDL6Gtn994EaA9myOovsVAvez7YSxLSHUk85NINIRyNq8/svNt6Y
	 eFwTmEo0S6SBR6iPpVw/LVvwVks9AsKJyczfKUktI6BsDuokIhgzW1FXl5z8GMRLROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KOLGLe4pf6NtT1WTZKNo8mongAlSah80tQ04ZZPXY/M=;
	b=ChIGrZYN7DzvvKp+a386LPEJkMsnN8qRR7TZFONVeked/Tsy8AT91y49O9fm5dIRN4zu
	 ANtLQzhdmus5UfC4jn2Y+B49sIXfg3QTSh6NYQpsKP3Y+Km8caQBc53eJ4yO3LehJret2
	 qMusVxsaJTOZ9BOUTkJ0fApfSm0j87J8ukdQT3F846wpLpQ1bFUIHlSMcyXVwbWUsNBYR
	 ZymbO0XfvUInJGzZmQsQbH1/XT7ouQSIQldfIb0B5Q2EunFXXY9xdWWLUDx9UOC+rrTaN
	 84B7U54RZrVYKCKSuZ8pGK81XoqF4A2a2s6L4gc/HAy+a904JzSsDXyDHA3fkZId/0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aacIA/aS";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3EE606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 16:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aacIA/aS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf40abf0dbso1595065e9.1
        for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 08:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647778; x=1799252578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KOLGLe4pf6NtT1WTZKNo8mongAlSah80tQ04ZZPXY/M=;
        b=aacIA/aSrx3TW7u1oHjxrkgqwKBLhM3Z5UPE4O49XCStW3/0xhAvDp5COf//uWODhy
         pwxhuD2klZbFyq4LO+J/r+0YTfUYg7SPR00H97r9ckDTZevJzOsRdCL5UylgiBbKAGdw
         JQ1+ns2hCHfhDbvPOrp/sN0TCGrAGfdrgh6RcMcyh70lfiV1HJERWT8dCZPfCnHO7f1D
         ZKUQ6xfSKHViqBo5BZre0nuHrrZbDfHR5rJpJIdRc0fDuWeN5FX90ydCQ26KIRjkNmhC
         y3z8tj7kY0nrItqjmIwQeOF03I2Yy4+QToye/aTIseJOQyHF/rPHcSMjOIHtOV4voGAv
         JEqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647778; x=1799252578;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KOLGLe4pf6NtT1WTZKNo8mongAlSah80tQ04ZZPXY/M=;
        b=g/C8FG/uCUp+1u78RoNzrqh3wx4R7Hg/0BcWa6nczWyvErhq0aRkEdNUY0qgHDGwYK
         H92Mnwpt06vbzYLdjQH7W7JUSLfUaqNeBjd6jktRErb06hKEGqKSvklA1hgjMNsCKha1
         YsCm8IPgk7CVlHl8czBpC6mlY2X4yY64AqFq5c/RyRB6DcldWjI5KPAQIkivw664KVX5
         jDu56EnnRV7ug7dyPqGBDnN8BwhOZQIgRoSClVNeFh0a/T28AVzxsfefMNXO4D+R28gJ
         FTiQw9QfZdj4JPDsaDJa2yPIhsdBl2PwH6hVkNNNN6fUGGnh7LmLgX/n7Jy7fAkKijaL
         qgcA==
X-Forwarded-Encrypted: i=1; AL+hErEtUjjwteF7rfRT1LJRsbNcSOxgnK7VfXT5H8I94+tcQ05JWxUBX7YjZ7bC3xc+afTYBtkYzwGadvQCZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqnO51Ke2/in+7BK/m237L1p8HykYTOgzlL3EuqDXLHLRx50K9
	Apb7387PX+iSx1/CvGFy3YaYc8ht44tX46mGsf3oSPy7XYsC/effXv4q
X-Gm-Gg: AZFdTZeh4PbWpF9hMCB0kL59mI0BPPdJPRQeA0rGkc3BI4KKCMiAeX3u6cBbRYjtKjS
	D0bktwVLxDh/Ku26GOwdKvrWfBdDPhLHVlJk6otSzlA+ga9oALnsndSsOs32/a9p3tj5LXArlY3
	vyTBGkFRxw1OqWMnQEb1msuxVDE869qGXL/muLcyJDq5V87rEk8q6EMrXbp8ppnovrfCZIfSzUG
	iZHNOA0d7/y2vSZPyKN7S7an8DdRUlTW8nhHeJ6x5MbmBaRdh4MO50DFQt/RPVOr6qKec8fCOaU
	4MJECsathQ7u5OPpQiT06cWd17KDWBDhxGoSf5BqknLq31MYlw8ba0F8SKIlMKPx6lagew37GZ9
	cUv5NXQ/g6FYakYcyni8C1tElYP06Dqfb3zJj5AbmLq4yVgJCTQLfTGQimFyxVk+DBNPudkc5Xg
	SCkMQDZohcDHQSdHtrfJan5pB9ksoFaTJ5nlJvnKze5ZfVsSjzqbRgpy2B9X+LKTxl+ewl/Uf3R
	d6oeiGjoHjAw7bkEY4TbpxGeLE1M3sFBKjDfP+o1LvH6DpTVTapfH5zbr8vkTJshJYZ898h/i0E
	kFU1zOpLr17rjRl1j3p5axUwuHWwx7V3HkBPTdoprSrn7NQIWDciqyZsA0ffpJ8Mf6sCkFiV2RE
	loB6yWbiVvQP0tdlrSoF9RqOT+gFJ4ScflWxJbOgPpn8thEGXz2jMoE8=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr309228725e9.1.1798647777698;
        Wed, 30 Dec 2026 08:22:57 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([151.135.219.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm64403966f8f.6.2026.12.30.08.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:22:57 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	=?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
Subject: [PATCH] HID: sensor: custom: Fix out-of-bounds access in sysfs attributes
Date: Wed, 30 Dec 2026 19:22:54 +0300
Message-ID: <20261230162254.494795-1-yigitturan29@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom sensor sysfs groups are named "input-<index>-<usage>" and
"feature-<index>-<usage>", where <index> is the index of the field in its
HID report. show_value() and store_value() parse it back from the
attribute name and use it as an index into sensor_inst->fields[]. That
array only has the fields in the collection of this sensor, taken from all
reports, so the two indexes differ when:

 - a report has fields of more than one sensor. The first field of the
   second sensor has a non-zero index, and the access can be beyond the
   end of the array.

 - a sensor uses more than one report ID of the same type. The index
   restarts at 0 for each report, so the attributes of the second report
   show the properties of the first one, and a write to a feature value is
   sent to the wrong report.

The attributes are world-readable. Reading the "minimum" attribute of a
custom sensor that shares its input report with another sensor gives:

  BUG: KASAN: slab-out-of-bounds in show_value+0xb05/0xb50
  Read of size 4 at addr ffff888004ec0640 by task python3/57

Look up the field that embeds the device attribute instead of computing
its position from the name. The sysfs attribute names are unchanged.
input_field_count has no users left, so remove it.

Fixes: 4a7de0519df5 ("HID: sensor: Custom and Generic sensor support")
Cc: stable@vger.kernel.org
Signed-off-by: Yiğit Turan <yigitturan29@gmail.com>
---
Found by code review, not on real hardware. Tested in QEMU with KASAN and
lockdep on virtual uhid devices, for both cases above: without the patch
the attributes are wrong and KASAN reports the read, with it all values
match the report descriptor and there is no report.

Tool use: the bug was found, and the patch and the test were written, with
the help of Claude (an AI assistant).

 drivers/hid/hid-sensor-custom.c | 60 +-
 1 file changed, 41 insertions(+), 19 deletions(-)

diff --git a/drivers/hid/hid-sensor-custom.c b/drivers/hid/hid-sensor-custom.c
--- a/drivers/hid/hid-sensor-custom.c
+++ b/drivers/hid/hid-sensor-custom.c
@@ -46,7 +46,6 @@ struct hid_sensor_custom {
 	struct hid_sensor_hub_callbacks callbacks;
 	int sensor_field_count;
 	struct hid_sensor_custom_field *fields;
-	int input_field_count;
 	int input_report_size;
 	int input_report_recd_size;
 	bool input_skip_sample;
@@ -278,12 +277,34 @@ static const struct attribute_group enab
 	.attrs = enable_sensor_attrs,
 };
 
+/*
+ * The index in an attribute name is the index of the field in its report. It is
+ * not an index into sensor_inst->fields[], which only has the fields of this
+ * sensor, from all of its reports. So look up the field that embeds @attr.
+ */
+static struct hid_sensor_custom_field *
+hid_sensor_custom_attr_to_field(struct hid_sensor_custom *sensor_inst,
+				struct device_attribute *attr)
+{
+	int i, j;
+
+	for (i = 0; i < sensor_inst->sensor_field_count; ++i) {
+		for (j = 0; j < HID_CUSTOM_MAX_CORE_ATTRS; ++j) {
+			if (attr == &sensor_inst->fields[i].sd_attrs[j])
+				return &sensor_inst->fields[i];
+		}
+	}
+
+	return NULL;
+}
+
 static ssize_t show_value(struct device *dev, struct device_attribute *attr,
 			  char *buf)
 {
 	struct hid_sensor_custom *sensor_inst = dev_get_drvdata(dev);
 	struct hid_sensor_hub_attribute_info *attribute;
-	int index, usage, field_index;
+	struct hid_sensor_custom_field *field;
+	int index, usage;
 	char name[HID_CUSTOM_NAME_LENGTH];
 	bool feature = false;
 	bool input = false;
@@ -292,19 +313,21 @@ static ssize_t show_value(struct device
 	if (sscanf(attr->attr.name, "feature-%x-%x-%s", &index, &usage,
 		   name) == 3) {
 		feature = true;
-		field_index = index + sensor_inst->input_field_count;
 	} else if (sscanf(attr->attr.name, "input-%x-%x-%s", &index, &usage,
 		   name) == 3) {
 		input = true;
-		field_index = index;
 	} else
 		return -EINVAL;
 
+	field = hid_sensor_custom_attr_to_field(sensor_inst, attr);
+	if (!field)
+		return -EINVAL;
+	attribute = &field->attribute;
+
 	if (!strncmp(name, "value", strlen("value"))) {
 		u32 report_id;
 		int ret;
 
-		attribute = &sensor_inst->fields[field_index].attribute;
 		report_id = attribute->report_id;
 		if (feature) {
 			u8 values[HID_CUSTOM_MAX_FEATURE_BYTES];
@@ -357,17 +380,15 @@ static ssize_t show_value(struct device
 						usage, report_id,
 						SENSOR_HUB_SYNC, false);
 	} else if (!strncmp(name, "units", strlen("units")))
-		value = sensor_inst->fields[field_index].attribute.units;
+		value = attribute->units;
 	else if (!strncmp(name, "unit-expo", strlen("unit-expo")))
-		value = sensor_inst->fields[field_index].attribute.unit_expo;
+		value = attribute->unit_expo;
 	else if (!strncmp(name, "size", strlen("size")))
-		value = sensor_inst->fields[field_index].attribute.size;
+		value = attribute->size;
 	else if (!strncmp(name, "minimum", strlen("minimum")))
-		value = sensor_inst->fields[field_index].attribute.
-							logical_minimum;
+		value = attribute->logical_minimum;
 	else if (!strncmp(name, "maximum", strlen("maximum")))
-		value = sensor_inst->fields[field_index].attribute.
-							logical_maximum;
+		value = attribute->logical_maximum;
 	else if (!strncmp(name, "name", strlen("name"))) {
 		struct hid_custom_usage_desc *usage_desc;
 
@@ -389,14 +410,17 @@ static ssize_t store_value(struct device
 			   const char *buf, size_t count)
 {
 	struct hid_sensor_custom *sensor_inst = dev_get_drvdata(dev);
-	int index, field_index, usage;
+	struct hid_sensor_custom_field *field;
+	int index, usage;
 	char name[HID_CUSTOM_NAME_LENGTH];
 	int value, ret;
 
 	if (sscanf(attr->attr.name, "feature-%x-%x-%s", &index, &usage,
-		   name) == 3) {
-		field_index = index + sensor_inst->input_field_count;
-	} else
+		   name) != 3)
+		return -EINVAL;
+
+	field = hid_sensor_custom_attr_to_field(sensor_inst, attr);
+	if (!field)
 		return -EINVAL;
 
 	if (!strncmp(name, "value", strlen("value"))) {
@@ -405,8 +429,7 @@ static ssize_t store_value(struct device
 		if (kstrtoint(buf, 0, &value) != 0)
 			return -EINVAL;
 
-		report_id = sensor_inst->fields[field_index].attribute.
-								report_id;
+		report_id = field->attribute.report_id;
 		ret = sensor_hub_set_feature(sensor_inst->hsdev, report_id,
 					     index, sizeof(value), &value);
 		if (ret)
@@ -516,7 +539,6 @@ static int hid_sensor_custom_add_field(s
 			 sizeof(sensor_field->group_name),
 			 "input-%x-%x", sensor_field->attribute.index,
 			 sensor_field->attribute.attrib_id);
-		sensor_inst->input_field_count++;
 		sensor_inst->input_report_size += (field->report_size *
 						   field->report_count) / 8;
 	}
