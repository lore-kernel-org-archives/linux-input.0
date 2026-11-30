Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017374;
	b=aUKus+gTPZN7AmSKgwzZfaINCSwhY9FXabo5+8ngj2NzWc+vX8znvh/yzF3sZfqcwoHm
	 aTUoxDkVwA32tiBTm08VYz19XY0oWNCdW2epBOqh08Ah55o1CSJ7Z9fCCFf6O/IYuXtJA
	 VFVzLPH9RZl3/HYUwz95/K7/JQPKpxR+++V/z4smasKH47zMrfarMcycOFGYoWLGfrJYv
	 R4qeLkvV8evOpQKxbUdTvegUdzAOQo6ezsKVSix0065OPnDh+DBNbK0cle7HOAMhX6b1o
	 mHeM3HZ6+5s/fDbb7OKZRe/iGHvG67xrhfOejyxyvjTXsBAtTMtiABSeyk7OYNLWF3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ytW49mKy+mKNXwmscTooXlM5/Cwv2o5r00YLBNZmghk=;
	b=KVrMsPw9mdP6yCoOa+QnFq3X7IjMSFfgUAChQH16LikQyFTAmNaS99R2b3y+o6DP6dsB
	 0p697ZEgdA5sbk3iYV/WxHpAC7D2sks6cfShmK7jEGUyigmpGW2saXEUhBEn/R3AZYeo/
	 Yzer4x9kwtjQfZKcp+WV0Az9Sk6qUXcg0OITmY4X9nvKzFa9JjKOtTsFnMLtHngDuTcSP
	 1OiYTFTP5J+l/6bXFc7ih8FGxP3pi4CquVjSTHg8bHHIEXwnz7gcbk7mAY4rYw9UAXlbp
	 e9ueMVzlSPInvJFs2KCmK2joU9auw2ZcE3/gFM1liyqwv79qjLfnYjvh1HzfbYS6iQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYe+Ipox;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586C0606A33A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 05:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586C0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYe+Ipox
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso5651023a12.0
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 21:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017374; x=1796622174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytW49mKy+mKNXwmscTooXlM5/Cwv2o5r00YLBNZmghk=;
        b=dYe+IpoxEtN02Z3b3NQlyLfzx2+zhlybzyp3nATrWZZRIfpDiE/cWDOKekVu20nl5z
         Xny5STjfU5zz0fX0VkTEitNOc1J+txQoumjam4y15+TQvhLDwhg5jpyd+W1DTL2Lv0Of
         JDy5ZZvnfkB0wM8FY3kALT9e4mIOCOWcN66qDzJx+UIReSKyacssm5RCwyJGQy8lfvEi
         UhDdxIXE26LQXxttIhOQ7KbPnU2F7VRzXlicy9+npTqlVT9etBgX1fpXKEaexSirw7eL
         /T3PVVK0sAalrDT4CvABzjJigEzI+2/H9Uc+m5JC25eIqKaK6QIDvbHZOGToXpVhwl49
         9eWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017374; x=1796622174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytW49mKy+mKNXwmscTooXlM5/Cwv2o5r00YLBNZmghk=;
        b=YZQwKFHkptGfoaSn5Nr7ga7hI1VM0Y2AaCqtPX++9uNOTKTSbyDrYbnGWCIyK7vHcF
         GNBw4y2tvbb8iaPwXUGRgYI6ZGlNgbYWmPYwGxDWnGbfyCyDZBtkVzG4K/fN4W2ILTDD
         w7C78e7hkVthWXIq/KG/cNudCC8DPnVSGeBaSwvQS0aiVzB/QUKr6L2go8Pd2TQ5vEqB
         +aAzUwitZyL2yiUg+KEoXu7hTGFdCU4HLKDXB16pO04hur3kL/5RfUX95J9XRmu8xxNh
         ZeFlf68rJozg1a7E1BzYJii31zsYgsmPlCNfKDAuT9LRVjdIBP9fMSc2f9uUdiRPMyue
         hbfw==
X-Gm-Message-State: APuU4Z8Gn1uNtJ4WwHcQ+pOEfvv31XctbcDrdXqDvG5tmk4wxycbhTO8
	nKQ1FMfjikCLsuH4F87ukaY+mpbScmwbhWlby5Pgt+0QV3uJF6RTRS0DwwYt8Q==
X-Gm-Gg: AZFdTZfzb2hYa+UdaRSSs7cY1sb5LSMsrKNze+G+4i1c7mKc8/AyQKS91/HWriRafmI
	I845In9amnH+6kZEWKMs5wX7Cs+2hFm4Nx2TKLLE10k+DOwyicJrnzzppG2kXeoAgH8E43Ev1uM
	BkqlWLXhzYpMSyonRT87HSiHHjAiw82Z03ZzvzqokT+s4EMNuwLJl+sY1u/gRrUv3ZK1LwBST4d
	kXpvYZnUC1107mlKQeeqR6t5SLK11H0++i1gRqUjDvjKWGmYjU/rpZizWlD1+kCo/v2h3jCaB8U
	y8RyGS2RFeJoa58HP3yvFZha6wk81vf7mWoOkiaPWJScNmNq+L55KNX8nzeeOZ5Iye8DDPhHRMr
	E7quhSlJvxzxnOLHOiTqifkwbE4twUOAe/FdsBk7iF8bY0M6EnS8XPUPFB1UV4xAtJne/+v4UYC
	E/d/lcmQAzaYnV2JtuAzB6AF0SbRi17g7T97L47rm2tu2+JbRzcVrFnidpoBhUzfblGE6agpEZf
	FfzgEdtGWUrcZZorDQgMlsqFcuBDybi5Xfj+iD66r6dMC8elYghDWh5xVSy67M458eazEfV4rs1
	8l7L6s+StptlT6mffCeaAoL/7L61cpvxz640O9gmbhAf0SwvbtVdBUHf33i+U3uJXzegyUMyoTn
	OqRWpjvqdztOtNLhF
X-Received: by 2002:a17:90b:1a92:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b41c85283fmr32585057a91.6.1796017373700;
        Sun, 29 Nov 2026 21:42:53 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:53 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: [PATCH 3/8] Input: adi - validate ID packet axis and button counts
Date: Sun, 29 Nov 2026 21:42:40 -0800
Message-ID: <20261130054245.2215181-4-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
References: <20261130054245.2215181-1-dmitry.torokhov@gmail.com>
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

adi_id_decode() only validates parsed axis, hat, and button counts
against the overall packet bit length, allowing malformed ID packets to
trigger integer underflow or out-of-bounds accesses against the static
per-model capability tables:

- When the 10-bit flag is set, subtracting a larger 8-bit axis count
  from the total axis count underflows.
- For ThunderPad Digital and WingMan GamePad, subtracting 4 pad bits
  from an insufficient button count underflows or leaves the pad index
  unreachable during packet decoding.
- Valid packet lengths up to 255 bits can describe far more axes or
  buttons than the static per-model tables contain, causing
  out-of-bounds reads, bitmask writes, and axis lookups during input
  registration, centering, and polling.

Consolidate the parallel model metadata arrays into a single descriptor
table that records each model's axis and key table sizes, attach the
selected model descriptor to the per-device state during ID decoding,
and reject ID packets that underflow axis or button counts or exceed
the selected model's table capacities.

Reported-by: sashiko-bot@kernel.org
Closes: https://sashiko.dev/#/bug/linux-92046c21-e0a8-4274-a502-20ca723131b1
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 107 ++++++++++++++++++++++++++---------
 1 file changed, 80 insertions(+), 27 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 3e34210de4ed..7eb193ca5390 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -42,20 +42,22 @@ MODULE_LICENSE("GPL");
 #define ADI_FLAG_HAT		0x04
 #define ADI_FLAG_10BIT		0x08
 
+#define ADI_ID_WMED		0x00
 #define ADI_ID_TPD		0x01
+#define ADI_ID_SIDECAR		0x02
+#define ADI_ID_CM2		0x03
+#define ADI_ID_WMI		0x04
+#define ADI_ID_WMF		0x05
 #define ADI_ID_WGP		0x06
+#define ADI_ID_WMED3D		0x07
 #define ADI_ID_WGPE		0x08
+#define ADI_ID_WGP_USB		0x09
 #define ADI_ID_MAX		0x0a
 
 /*
  * Names, buttons, axes ...
  */
 
-static char *adi_names[] = {	"WingMan Extreme Digital", "ThunderPad Digital", "SideCar", "CyberMan 2",
-				"WingMan Interceptor", "WingMan Formula", "WingMan GamePad",
-				"WingMan Extreme Digital 3D", "WingMan GamePad Extreme",
-				"WingMan GamePad USB", "Unknown Device %#x" };
-
 static char adi_wmgpe_abs[] =	{ ABS_X, ABS_Y, ABS_HAT0X, ABS_HAT0Y };
 static char adi_wmi_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
 static char adi_wmed3d_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_RZ, ABS_HAT0X, ABS_HAT0Y };
@@ -67,11 +69,35 @@ static short adi_wmi_key[] =	{ BTN_TRIGGER,  BTN_TOP, BTN_THUMB, BTN_TOP2, BTN_B
 static short adi_wmed3d_key[] =	{ BTN_TRIGGER, BTN_THUMB, BTN_THUMB2, BTN_TOP, BTN_TOP2, BTN_BASE, BTN_BASE2 };
 static short adi_cm2_key[] =	{ BTN_1, BTN_2, BTN_3, BTN_4, BTN_5, BTN_6, BTN_7, BTN_8 };
 
-static char* adi_abs[] = { adi_wmi_abs, adi_wmgpe_abs, adi_wmf_abs, adi_cm2_abs, adi_wmi_abs, adi_wmf_abs,
-			   adi_wmgpe_abs, adi_wmed3d_abs, adi_wmgpe_abs, adi_wmgpe_abs, adi_wmi_abs };
+struct adi_model {
+	const char *name;
+	const char *abs;
+	const short *key;
+	unsigned char num_abs;
+	unsigned char num_key;
+};
+
+#define ADI_MODEL(_name, _abs, _key) {	\
+	.name = (_name),		\
+	.abs = (_abs),			\
+	.num_abs = ARRAY_SIZE(_abs),	\
+	.key = (_key),			\
+	.num_key = ARRAY_SIZE(_key),	\
+}
 
-static short* adi_key[] = { adi_wmi_key, adi_wmgpe_key, adi_cm2_key, adi_cm2_key, adi_wmi_key, adi_cm2_key,
-			    adi_wmgpe_key, adi_wmed3d_key, adi_wmgpe_key, adi_wmgpe_key, adi_wmi_key };
+static const struct adi_model adi_models[] = {
+	[ADI_ID_WMED] = ADI_MODEL("WingMan Extreme Digital", adi_wmi_abs, adi_wmi_key),
+	[ADI_ID_TPD] = ADI_MODEL("ThunderPad Digital", adi_wmgpe_abs, adi_wmgpe_key),
+	[ADI_ID_SIDECAR] = ADI_MODEL("SideCar", adi_wmf_abs, adi_cm2_key),
+	[ADI_ID_CM2] = ADI_MODEL("CyberMan 2", adi_cm2_abs, adi_cm2_key),
+	[ADI_ID_WMI] = ADI_MODEL("WingMan Interceptor", adi_wmi_abs, adi_wmi_key),
+	[ADI_ID_WMF] = ADI_MODEL("WingMan Formula", adi_wmf_abs, adi_cm2_key),
+	[ADI_ID_WGP] = ADI_MODEL("WingMan GamePad", adi_wmgpe_abs, adi_wmgpe_key),
+	[ADI_ID_WMED3D] = ADI_MODEL("WingMan Extreme Digital 3D", adi_wmed3d_abs, adi_wmed3d_key),
+	[ADI_ID_WGPE] = ADI_MODEL("WingMan GamePad Extreme", adi_wmgpe_abs, adi_wmgpe_key),
+	[ADI_ID_WGP_USB] = ADI_MODEL("WingMan GamePad USB", adi_wmgpe_abs, adi_wmgpe_key),
+	[ADI_ID_MAX] = ADI_MODEL("Unknown Device %#x", adi_wmi_abs, adi_wmi_key),
+};
 
 /*
  * Hat to axis conversion arrays.
@@ -97,8 +123,7 @@ struct adi {
 	char axes8;
 	signed char pad;
 	char hats;
-	char *abs;
-	short *key;
+	const struct adi_model *model;
 	char name[ADI_MAX_NAME_LENGTH];
 	char cname[ADI_MAX_CNAME_LENGTH];
 	char phys[ADI_MAX_PHYS_LENGTH];
@@ -112,6 +137,11 @@ struct adi_port {
 	int reads;
 };
 
+static int adi_num_axes(const struct adi *adi)
+{
+	return adi->axes10 + adi->axes8 + (adi->hats + (adi->pad != -1)) * 2;
+}
+
 /*
  * adi_read_packet() reads a Logitech ADI packet.
  */
@@ -211,8 +241,8 @@ static inline int adi_get_bits(struct adi *adi, int count)
 static int adi_decode(struct adi *adi)
 {
 	struct input_dev *dev = adi->dev;
-	char *abs = adi->abs;
-	short *key = adi->key;
+	const char *abs = adi->model->abs;
+	const short *key = adi->model->key;
 	int i, t;
 
 	if (adi->ret < adi->length || adi->id != (adi_get_bits(adi, 4) | (adi_get_bits(adi, 4) << 4)))
@@ -324,6 +354,8 @@ static void adi_init_digital(struct gameport *gameport)
 
 static void adi_id_decode(struct adi *adi, struct adi_port *port)
 {
+	struct device *dev = &port->gameport->dev;
+	const struct adi_model *model;
 	int i, t;
 
 	if (adi->ret < ADI_MIN_ID_LENGTH) /* Minimum ID packet length */
@@ -361,6 +393,12 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 	i = adi_get_bits(adi, 4);
 
 	if (t & ADI_FLAG_10BIT) {
+		if (i > adi->axes8) {
+			dev_warn(dev, "Bad 10-bit axis count (%d > %d)\n",
+				 i, adi->axes8);
+			adi->length = 0;
+			return;
+		}
 		adi->axes10 = adi->axes8 - i;
 		adi->axes8 = i;
 	}
@@ -381,37 +419,52 @@ static void adi_id_decode(struct adi *adi, struct adi_port *port)
 	switch (adi->id) {
 		case ADI_ID_TPD:
 			adi->pad = 4;
-			adi->buttons -= 4;
 			break;
 		case ADI_ID_WGP:
 			adi->pad = 0;
-			adi->buttons -= 4;
 			break;
 		default:
 			adi->pad = -1;
 			break;
 	}
+
+	if (adi->pad >= 0) {
+		if (adi->buttons <= adi->pad + 4) {
+			dev_warn(dev, "Invalid button count %d for pad %d\n",
+				 adi->buttons, adi->pad);
+			adi->length = 0;
+			return;
+		}
+		adi->buttons -= 4;
+	}
+
+	model = &adi_models[adi->id < ADI_ID_MAX ? adi->id : ADI_ID_MAX];
+	if (adi_num_axes(adi) > model->num_abs || adi->buttons > model->num_key) {
+		dev_warn(dev,
+			 "Model %#x reports too many axes (%d, max %d) or buttons (%d, max %d)\n",
+			 adi->id, adi_num_axes(adi), model->num_abs,
+			 adi->buttons, model->num_key);
+		adi->length = 0;
+		return;
+	}
+
+	adi->model = model;
 }
 
 static int adi_init_input(struct adi *adi, struct adi_port *port, int half)
 {
 	struct input_dev *input_dev;
 	char buf[ADI_MAX_NAME_LENGTH];
-	int i, t;
+	int i;
 
 	adi->dev = input_dev = input_allocate_device();
 	if (!input_dev)
 		return -ENOMEM;
 
-	t = adi->id < ADI_ID_MAX ? adi->id : ADI_ID_MAX;
-
-	snprintf(buf, ADI_MAX_PHYS_LENGTH, adi_names[t], adi->id);
+	snprintf(buf, ADI_MAX_PHYS_LENGTH, adi->model->name, adi->id);
 	scnprintf(adi->name, ADI_MAX_NAME_LENGTH, "Logitech %s [%s]", buf, adi->cname);
 	snprintf(adi->phys, ADI_MAX_PHYS_LENGTH, "%s/input%d", port->gameport->phys, half);
 
-	adi->abs = adi_abs[t];
-	adi->key = adi_key[t];
-
 	input_dev->name = adi->name;
 	input_dev->phys = adi->phys;
 	input_dev->id.bustype = BUS_GAMEPORT;
@@ -427,11 +480,11 @@ static int adi_init_input(struct adi *adi, struct adi_port *port, int half)
 
 	input_dev->evbit[0] = BIT_MASK(EV_KEY) | BIT_MASK(EV_ABS);
 
-	for (i = 0; i < adi->axes10 + adi->axes8 + (adi->hats + (adi->pad != -1)) * 2; i++)
-		set_bit(adi->abs[i], input_dev->absbit);
+	for (i = 0; i < adi_num_axes(adi); i++)
+		set_bit(adi->model->abs[i], input_dev->absbit);
 
 	for (i = 0; i < adi->buttons; i++)
-		set_bit(adi->key[i], input_dev->keybit);
+		set_bit(adi->model->key[i], input_dev->keybit);
 
 	return 0;
 }
@@ -443,9 +496,9 @@ static void adi_init_center(struct adi *adi)
 	if (!adi->length)
 		return;
 
-	for (i = 0; i < adi->axes10 + adi->axes8 + (adi->hats + (adi->pad != -1)) * 2; i++) {
+	for (i = 0; i < adi_num_axes(adi); i++) {
 
-		t = adi->abs[i];
+		t = adi->model->abs[i];
 		x = input_abs_get_val(adi->dev, t);
 
 		if (t == ABS_THROTTLE || t == ABS_RUDDER || adi->id == ADI_ID_WGPE)
-- 
2.56.1.839.g22a8290db9-goog

