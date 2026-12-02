Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182862;
	b=BxuIj3FNrcp9SKAdxbxhWqWYJqCoZVhTbU1xXvqMuDi9Z7lUkOKq+7FAvbAK6gstpyIT
	 cqU4fs4kuM/1dHcz2GEDIIQtDQyngYa6D0LgzUxy7TQAiaQchGkKpEMG99I2PeOglbYmv
	 tsotsPDNAcKVj7aO/p+0wFp0KVZS9mBz7vNjS1aLF7isLKBZOlsRvme+qbdPakwWz8m1l
	 nWImpgodlYWFlADDxnR7n5HsjpUt2tkW8YWBrM8Lmag83PONim4Xd8cI7pNI+MFCN0d4c
	 mkx3xxsUB0ssitNSo9yXZdb96B3xR1g4SZkbvzbej8x3+wV3viSo2pNMJBJpZSALLSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182862;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=9YKxyS9wdhtpsHk6F0TM/CGP22CNmQvdOI/yUssTJjI=;
	b=3z38HBp+iXfk2KqO7TiBeO8FOHUZ0gTq4QMRdhayfzv8S6I6jAcyuK/bHs+6s1XMPsXg
	 9iZkKM7M293DNmVIVyYObzQnmMtB3Q9wuYgafyNKSJD3tf02QSHxloXsNNAazh+vCNdgI
	 fFzStLyFlxWCPzwe/vPej5fCC88XX2rmL071l/WZ/euPI6Am1fcGnrNqAq545Jg/cPYAS
	 /LK3E5XgrGxgfYbwWqq5XyQIfFeXVSpz4EGLGFFTzjd/sniYG2qngfGb4IL+RIwq4qmik
	 azQj5SzSqWPZsjn7HcP02Up25TPuDhxGQZ8R8YAC7bfpCt/5yCReR3xmISvYs+NaFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gr8OcEFZ;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50B4A606A323;
	Wed,  2 Dec 2026 03:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B4A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gr8OcEFZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=9YKxyS9wdhtpsHk6F0TM/CGP22CNmQvdOI
	/yUssTJjI=; b=gr8OcEFZu9sOf6/feWNGN8vEhSSG0RT8XHWnyBhazoumo/KBAt
	VWymFarmwF+ooFQVp41t4Qq75s8ahqqRS+U2q99wXCxtPeyUygcEd9vObdhULnvv
	0tnHPA5fx11PPAMSfYE25K3W8BmfdUvXEZHuas7YGRDic4VcmO1WLbOy4=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXo0cnkw9r92saAQ--.312S6;
	Wed, 02 Dec 2026 11:40:49 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: dmitry.torokhov@gmail.com,
	hansg@kernel.org
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	kholk11@gmail.com,
	gchan9527@gmail.com
Subject: [PATCH v3 5/7] Input: novatek-nvt-ts - add NT36536 packet decoding
Date: Wed,  2 Dec 2026 11:40:21 +0800
Message-ID: <20261202034023.1744045-5-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202034023.1744045-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202034023.1744045-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgAXo0cnkw9r92saAQ--.312S6
X-Coremail-Antispam: 1UD129KBjvAXoWfGF18AFW8uw45AFy5Xw4xJFb_yoW8WF17Go
	WfXFnxX3WxK34DC39rCwn5tFnrX3WfWr15uwsxKw4DAanxJw4Yga4Ika4jvF47WanYkr4U
	Jry5XFyFya98tF1xn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUO27k0a2IF6w4kM7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2
	F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjx
	v20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2
	z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04
	v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUgebkDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAhsC

NT36xxx controllers differ from the NT11205 in the touch packet layout:
the report starts with the touch records and the checksum of their first
64 bytes follows at offset 64, coordinates are 16 bit big endian and the
fifth byte of a record holds the contact width. They also have no
parameter block, so the geometry comes from the device tree and the
number of slots from the chip data.

Add a per chip report callback and move the NT11205 decoding behind it, add
the NT36xxx decoding with its packet checksum, and make the parameter block
read conditional on the chip data advertising a chip id.

The NT36536 itself is a no-flash part and needs its firmware downloaded by
the host before it reports touches; that is a separate patch, so this one
only adds the SPI match entries and the binding compatible.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
Changes in v3:
- include <linux/bitfield.h> for FIELD_GET(); it is currently only reachable
  through architecture headers, so the file does not build on x86_64.
- decode the touch records from the start of the report and checksum its
  first 64 bytes: the first byte of a register read is the first report
  byte, so the previous offsets shifted every record by one.
- set up ABS_MT_TOUCH_MAJOR, otherwise the input core drops the width that
  the NT36xxx decoder reports.
- for controllers without a parameter block, set the X and Y capabilities
  before touchscreen_parse_properties() so that the device tree geometry is
  applied to them, and reject a device tree that carries none.
- keep EXPORT_SYMBOL_GPL(nvt_nt36672a_ts_data) next to its definition.

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 .../input/touchscreen/novatek-nvt-ts-core.c   | 190 +++++++++++++++---
 .../input/touchscreen/novatek-nvt-ts-i2c.c    |   2 +-
 .../input/touchscreen/novatek-nvt-ts-spi.c    |   4 +-
 drivers/input/touchscreen/novatek-nvt-ts.h    |  28 ++-
 4 files changed, 185 insertions(+), 39 deletions(-)

diff --git a/drivers/input/touchscreen/novatek-nvt-ts-core.c b/drivers/input/touchscreen/novatek-nvt-ts-core.c
index d0e2c8bf22157..d1035f6058ed6 100644
--- a/drivers/input/touchscreen/novatek-nvt-ts-core.c
+++ b/drivers/input/touchscreen/novatek-nvt-ts-core.c
@@ -9,8 +9,10 @@
  * Copyright (c) 2023 Hans de Goede <hdegoede@redhat.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
+#include <linux/irq.h>
 #include <linux/input/mt.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -31,9 +33,12 @@ static int nvt_ts_read_data(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t co
 	return data->bus_ops->read(data, reg, buf, count);
 }
 
-static irqreturn_t nvt_ts_irq(int irq, void *dev_id)
+/*
+ * NT11205/NT36672A packet: one record per touch slot, 6 bytes each, 12 bit
+ * coordinates packed as x = b[1] << 4 | b[3] >> 4, y = b[2] << 4 | b[3] & 0xf.
+ */
+static int nvt_ts_report_nt11205(struct nvt_ts_data *data)
 {
-	struct nvt_ts_data *data = dev_id;
 	struct device *dev = data->dev;
 	int i, error, slot, x, y;
 	bool active;
@@ -42,7 +47,7 @@ static irqreturn_t nvt_ts_irq(int irq, void *dev_id)
 	error = nvt_ts_read_data(data, NVT_TS_TOUCH_START, data->buf,
 				 data->max_touches * NVT_TS_TOUCH_SIZE);
 	if (error)
-		return IRQ_HANDLED;
+		return error;
 
 	for (i = 0; i < data->max_touches; i++) {
 		touch = &data->buf[i * NVT_TS_TOUCH_SIZE];
@@ -81,6 +86,77 @@ static irqreturn_t nvt_ts_irq(int irq, void *dev_id)
 	input_mt_sync_frame(data->input);
 	input_sync(data->input);
 
+	return 0;
+}
+
+/*
+ * NT36xxx checksum: the byte at NVT_TS_NT36XXX_CHECKSUM is the two's
+ * complement of the sum of the first 64 bytes of the report.
+ */
+static bool nvt_ts_nt36xxx_checksum_ok(const u8 *buf)
+{
+	u8 sum = 0;
+	int i;
+
+	for (i = 0; i < NVT_TS_NT36XXX_CHECKSUM; i++)
+		sum += buf[i];
+
+	return (u8)(~sum + 1) == buf[NVT_TS_NT36XXX_CHECKSUM];
+}
+
+/*
+ * NT36xxx packet: 6 byte touch records at the start of the report with the
+ * checksum at offset 64, coordinates are 16 bit big endian and b[5] carries
+ * the width.
+ */
+static int nvt_ts_report_nt36xxx(struct nvt_ts_data *data)
+{
+	struct device *dev = data->dev;
+	int i, error;
+
+	error = nvt_ts_read_data(data, NVT_TS_TOUCH_START, data->buf,
+				 NVT_TS_NT36XXX_PACKET_SIZE);
+	if (error)
+		return error;
+
+	if (!nvt_ts_nt36xxx_checksum_ok(data->buf)) {
+		dev_dbg(dev, "bad touch packet checksum\n");
+		return -EIO;
+	}
+
+	for (i = 0; i < data->max_touches; i++) {
+		const u8 *touch = &data->buf[i * NVT_TS_TOUCH_SIZE];
+		u8 state = FIELD_GET(NVT_TS_TOUCH_TYPE_MASK, touch[0]);
+		unsigned int id = (touch[0] >> NVT_TS_TOUCH_SLOT_SHIFT) - 1;
+		unsigned int x, y, width;
+
+		if (state != NVT_TS_TOUCH_NEW && state != NVT_TS_TOUCH_UPDATE)
+			continue;
+		if (id >= data->max_touches)
+			continue;
+
+		x = get_unaligned_be16(&touch[1]);
+		y = get_unaligned_be16(&touch[3]);
+		width = touch[5] ?: 1;
+
+		input_mt_slot(data->input, id);
+		input_mt_report_slot_state(data->input, MT_TOOL_FINGER, true);
+		touchscreen_report_pos(data->input, &data->prop, x, y, true);
+		input_report_abs(data->input, ABS_MT_TOUCH_MAJOR, width);
+	}
+
+	input_mt_sync_frame(data->input);
+	input_sync(data->input);
+
+	return 0;
+}
+
+static irqreturn_t nvt_ts_irq(int irq, void *dev_id)
+{
+	struct nvt_ts_data *data = dev_id;
+
+	data->chip->report_touches(data);
+
 	return IRQ_HANDLED;
 }
 
@@ -137,9 +213,10 @@ int nvt_ts_resume(struct device *dev)
 EXPORT_SYMBOL_GPL(nvt_ts_resume);
 
 int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
-		 const struct nvt_ts_i2c_chip_data *chip, int irq,
+		 const struct nvt_ts_chip_data *chip, int irq,
 		 unsigned int bustype, const char *name)
 {
+	unsigned long irq_flags;
 	int error, width, height, irq_type;
 	struct nvt_ts_data *data;
 	struct input_dev *input;
@@ -157,6 +234,7 @@ int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
 
 	data->dev = dev;
 	data->bus_ops = bus_ops;
+	data->chip = chip;
 	data->irq = irq;
 
 	/*
@@ -191,33 +269,52 @@ int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
 
 	/* Wait for controller to come out of reset before params read */
 	msleep(100);
-	error = nvt_ts_read_data(data, NVT_TS_PARAMETERS_START,
-				 data->buf, NVT_TS_PARAMS_SIZE);
+
+	width = 0;
+	height = 0;
+	irq_type = -1;
+
+	if (chip->chip_id) {
+		/*
+		 * NT11205/NT36672A describe themselves: geometry, slot count
+		 * and interrupt type all come from the parameter block.
+		 */
+		error = nvt_ts_read_data(data, NVT_TS_PARAMETERS_START,
+					 data->buf, NVT_TS_PARAMS_SIZE);
+		if (error)
+			goto out_power_down;
+
+		width = get_unaligned_be16(&data->buf[NVT_TS_PARAMS_WIDTH]);
+		height = get_unaligned_be16(&data->buf[NVT_TS_PARAMS_HEIGHT]);
+		data->max_touches = data->buf[NVT_TS_PARAMS_MAX_TOUCH];
+		irq_type = data->buf[NVT_TS_PARAMS_IRQ_TYPE];
+
+		if (width > NVT_TS_MAX_SIZE || height >= NVT_TS_MAX_SIZE ||
+		    data->max_touches > NVT_TS_MAX_TOUCHES ||
+		    irq_type >= ARRAY_SIZE(nvt_ts_irq_type) ||
+		    data->buf[NVT_TS_PARAMS_CHIP_ID] != chip->chip_id) {
+			dev_err(dev, "Unsupported touchscreen parameters: %*ph\n",
+				NVT_TS_PARAMS_SIZE, data->buf);
+			error = -EIO;
+			goto out_power_down;
+		}
+
+		dev_dbg(dev, "Detected %dx%d touchscreen with %d max touches\n",
+			width, height, data->max_touches);
+
+		if (data->buf[NVT_TS_PARAMS_MAX_BUTTONS])
+			dev_warn(dev, "Touchscreen buttons are not supported\n");
+	} else {
+		/* No parameter block: geometry comes from DT, slots from chip data */
+		data->max_touches = chip->max_touches;
+	}
+
+out_power_down:
 	gpiod_set_value_cansleep(data->reset_gpio, 1); /* Put back in reset */
 	regulator_bulk_disable(ARRAY_SIZE(data->regulators), data->regulators);
 	if (error)
 		return error;
 
-	width  = get_unaligned_be16(&data->buf[NVT_TS_PARAMS_WIDTH]);
-	height = get_unaligned_be16(&data->buf[NVT_TS_PARAMS_HEIGHT]);
-	data->max_touches = data->buf[NVT_TS_PARAMS_MAX_TOUCH];
-	irq_type = data->buf[NVT_TS_PARAMS_IRQ_TYPE];
-
-	if (width > NVT_TS_MAX_SIZE || height >= NVT_TS_MAX_SIZE ||
-	    data->max_touches > NVT_TS_MAX_TOUCHES ||
-	    irq_type >= ARRAY_SIZE(nvt_ts_irq_type) ||
-	    data->buf[NVT_TS_PARAMS_CHIP_ID] != chip->chip_id) {
-		dev_err(dev, "Unsupported touchscreen parameters: %*ph\n",
-			NVT_TS_PARAMS_SIZE, data->buf);
-		return -EIO;
-	}
-
-	dev_dbg(dev, "Detected %dx%d touchscreen with %d max touches\n",
-		width, height, data->max_touches);
-
-	if (data->buf[NVT_TS_PARAMS_MAX_BUTTONS])
-		dev_warn(dev, "Touchscreen buttons are not supported\n");
-
 	input = devm_input_allocate_device(dev);
 	if (!input)
 		return -ENOMEM;
@@ -227,9 +324,22 @@ int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
 	input->open = nvt_ts_start;
 	input->close = nvt_ts_stop;
 
-	input_set_abs_params(input, ABS_MT_POSITION_X, 0, width - 1, 0, 0);
-	input_set_abs_params(input, ABS_MT_POSITION_Y, 0, height - 1, 0, 0);
+	if (width)
+		input_set_abs_params(input, ABS_MT_POSITION_X, 0, width - 1, 0, 0);
+	else
+		input_set_capability(input, EV_ABS, ABS_MT_POSITION_X);
+	if (height)
+		input_set_abs_params(input, ABS_MT_POSITION_Y, 0, height - 1, 0, 0);
+	else
+		input_set_capability(input, EV_ABS, ABS_MT_POSITION_Y);
+	input_set_abs_params(input, ABS_MT_TOUCH_MAJOR, 0, 255, 0, 0);
+
 	touchscreen_parse_properties(input, true, &data->prop);
+	if (!input_abs_get_max(input, ABS_MT_POSITION_X) ||
+	    !input_abs_get_max(input, ABS_MT_POSITION_Y)) {
+		dev_err(dev, "touchscreen-size-x and/or -y missing\n");
+		return -EINVAL;
+	}
 
 	error = input_mt_init_slots(input, data->max_touches,
 				    INPUT_MT_DIRECT | INPUT_MT_DROP_UNUSED);
@@ -239,9 +349,13 @@ int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
 	data->input = input;
 	input_set_drvdata(input, data);
 
+	if (irq_type >= 0)
+		irq_flags = nvt_ts_irq_type[irq_type];
+	else
+		irq_flags = irq_get_trigger_type(data->irq) ?: IRQF_TRIGGER_FALLING;
+
 	error = devm_request_threaded_irq(dev, data->irq, NULL, nvt_ts_irq,
-					  IRQF_ONESHOT | IRQF_NO_AUTOEN |
-						nvt_ts_irq_type[irq_type],
+					  IRQF_ONESHOT | IRQF_NO_AUTOEN | irq_flags,
 					  name, data);
 	if (error) {
 		dev_err(dev, "failed to request irq: %d\n", error);
@@ -258,16 +372,28 @@ int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
 }
 EXPORT_SYMBOL_GPL(nvt_ts_probe);
 
-const struct nvt_ts_i2c_chip_data nvt_nt11205_ts_data = {
+const struct nvt_ts_chip_data nvt_nt11205_ts_data = {
 	.chip_id = 0x05,
+	.report_touches = nvt_ts_report_nt11205,
 };
 EXPORT_SYMBOL_GPL(nvt_nt11205_ts_data);
 
-const struct nvt_ts_i2c_chip_data nvt_nt36672a_ts_data = {
+const struct nvt_ts_chip_data nvt_nt36672a_ts_data = {
 	.chip_id = 0x08,
+	.report_touches = nvt_ts_report_nt11205,
 };
 EXPORT_SYMBOL_GPL(nvt_nt36672a_ts_data);
 
+/*
+ * NT36xxx parts have no parameter block and (in the no-flash variants) need
+ * their firmware downloaded by the host, so max_touches comes from here.
+ */
+const struct nvt_ts_chip_data nvt_nt36536_ts_data = {
+	.max_touches = NVT_TS_MAX_TOUCHES,
+	.report_touches = nvt_ts_report_nt36xxx,
+};
+EXPORT_SYMBOL_GPL(nvt_nt36536_ts_data);
+
 MODULE_DESCRIPTION("Novatek NVT touchscreen core driver");
 MODULE_AUTHOR("Hans de Goede <hdegoede@redhat.com>");
 MODULE_LICENSE("GPL");
diff --git a/drivers/input/touchscreen/novatek-nvt-ts-i2c.c b/drivers/input/touchscreen/novatek-nvt-ts-i2c.c
index 8991a0d531a45..1dec7bbba7cec 100644
--- a/drivers/input/touchscreen/novatek-nvt-ts-i2c.c
+++ b/drivers/input/touchscreen/novatek-nvt-ts-i2c.c
@@ -45,7 +45,7 @@ static const struct nvt_ts_bus_ops nvt_ts_i2c_bus_ops = {
 
 static int nvt_ts_i2c_probe(struct i2c_client *client)
 {
-	const struct nvt_ts_i2c_chip_data *chip = i2c_get_match_data(client);
+	const struct nvt_ts_chip_data *chip = i2c_get_match_data(client);
 
 	if (!chip)
 		return -EINVAL;
diff --git a/drivers/input/touchscreen/novatek-nvt-ts-spi.c b/drivers/input/touchscreen/novatek-nvt-ts-spi.c
index 8840e764623d3..4691b97a7e523 100644
--- a/drivers/input/touchscreen/novatek-nvt-ts-spi.c
+++ b/drivers/input/touchscreen/novatek-nvt-ts-spi.c
@@ -61,7 +61,7 @@ static const struct nvt_ts_bus_ops nvt_ts_spi_bus_ops = {
 
 static int nvt_ts_spi_probe(struct spi_device *spi)
 {
-	const struct nvt_ts_i2c_chip_data *chip = spi_get_device_match_data(spi);
+	const struct nvt_ts_chip_data *chip = spi_get_device_match_data(spi);
 
 	if (!chip)
 		return -EINVAL;
@@ -72,6 +72,7 @@ static int nvt_ts_spi_probe(struct spi_device *spi)
 
 static const struct of_device_id nvt_ts_spi_of_match[] = {
 	{ .compatible = "novatek,nt11205-ts", .data = &nvt_nt11205_ts_data },
+	{ .compatible = "novatek,nt36536-ts", .data = &nvt_nt36536_ts_data },
 	{ .compatible = "novatek,nt36672a-ts", .data = &nvt_nt36672a_ts_data },
 	{ }
 };
@@ -79,6 +80,7 @@ MODULE_DEVICE_TABLE(of, nvt_ts_spi_of_match);
 
 static const struct spi_device_id nvt_ts_spi_id[] = {
 	{ .name = "nt11205-ts", .driver_data = (unsigned long)&nvt_nt11205_ts_data },
+	{ .name = "nt36536-ts", .driver_data = (unsigned long)&nvt_nt36536_ts_data },
 	{ .name = "nt36672a-ts", .driver_data = (unsigned long)&nvt_nt36672a_ts_data },
 	{ }
 };
diff --git a/drivers/input/touchscreen/novatek-nvt-ts.h b/drivers/input/touchscreen/novatek-nvt-ts.h
index 096f7ade4f513..d82a68b7b0b52 100644
--- a/drivers/input/touchscreen/novatek-nvt-ts.h
+++ b/drivers/input/touchscreen/novatek-nvt-ts.h
@@ -32,6 +32,13 @@
 #define NVT_TS_MAX_TOUCHES		10
 #define NVT_TS_MAX_SIZE			4096
 
+/* NT36xxx touch report: 109 bytes, the first 64 covered by the checksum */
+#define NVT_TS_NT36XXX_PACKET_SIZE	109
+#define NVT_TS_NT36XXX_CHECKSUM		64
+
+/* Large enough for every packet this driver reads */
+#define NVT_TS_MAX_PACKET		NVT_TS_NT36XXX_PACKET_SIZE
+
 #define NVT_TS_TOUCH_INVALID		0xff
 #define NVT_TS_TOUCH_SLOT_SHIFT		3
 #define NVT_TS_TOUCH_TYPE_MASK		GENMASK(2, 0)
@@ -52,30 +59,41 @@ struct nvt_ts_bus_ops {
 	int (*read)(struct nvt_ts_data *data, u8 reg, u8 *buf, size_t count);
 };
 
-struct nvt_ts_i2c_chip_data {
+/**
+ * struct nvt_ts_chip_data - per controller variant data
+ * @chip_id: chip id expected in the parameter block, 0 when the controller
+ *	     has no parameter block at all
+ * @max_touches: touch slots, used when there is no parameter block
+ * @report_touches: decode one touch packet into input events
+ */
+struct nvt_ts_chip_data {
 	u8 chip_id;
+	unsigned int max_touches;
+	int (*report_touches)(struct nvt_ts_data *data);
 };
 
 struct nvt_ts_data {
 	struct device *dev;
 	const struct nvt_ts_bus_ops *bus_ops;
+	const struct nvt_ts_chip_data *chip;
 	struct input_dev *input;
 	int irq;
 	struct gpio_desc *reset_gpio;
 	struct regulator_bulk_data regulators[2];
 	struct touchscreen_properties prop;
 	int max_touches;
-	u8 buf[NVT_TS_TOUCH_SIZE * NVT_TS_MAX_TOUCHES];
+	u8 buf[NVT_TS_MAX_PACKET];
 };
 
 int nvt_ts_probe(struct device *dev, const struct nvt_ts_bus_ops *bus_ops,
-		 const struct nvt_ts_i2c_chip_data *chip, int irq,
+		 const struct nvt_ts_chip_data *chip, int irq,
 		 unsigned int bustype, const char *name);
 
 int nvt_ts_suspend(struct device *dev);
 int nvt_ts_resume(struct device *dev);
 
-extern const struct nvt_ts_i2c_chip_data nvt_nt11205_ts_data;
-extern const struct nvt_ts_i2c_chip_data nvt_nt36672a_ts_data;
+extern const struct nvt_ts_chip_data nvt_nt11205_ts_data;
+extern const struct nvt_ts_chip_data nvt_nt36672a_ts_data;
+extern const struct nvt_ts_chip_data nvt_nt36536_ts_data;
 
 #endif /* _NOVATEK_NVT_TS_H */

