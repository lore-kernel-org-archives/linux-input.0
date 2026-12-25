Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798204697;
	b=UHMHoefVzk1dwV1O4X7Z1BlkRLFPZAJVidMNJBWDuiDsS2IRu8Z6KdL9cTME9A9Z5lLC
	 h7x8xA6VwJCHJ7refLQCOhDM2Gd//Welh9odeNHxLHjeZIigI9t1da7EcjojYE7PwrbCA
	 48j049woS82iulVLhc5i40m9VknGnuAVosw/BWGssJ99pDmBsqz4TV8pIuv8tD34D4qke
	 31gKplpUFNz3dfokxxR88LLrup7ZsLzo52waAzE9mmhChYC0CUVa0ZnO3hG3bBe7QxKxt
	 X0T+TvWRSqY9jQwETCnCjrVF6p9tjTJJvdlwwqVb0atYWAbjVLqmVwQVX9513l1l3kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204697;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f+QcVikOetXynQFaynFV8IclTJOi8hjgMs8KaB40Owc=;
	b=Y63s0TnVF11kyb9s2xj3QfnyLhn+/7kvPp4156tJQ4DzKVTJiCl6ZJhc7G/BSMZGwwYI
	 3XMd6AS8tBi4ct82X475db1ijeJc9Q5sPfS17k5nPlhtFfhot7rQadC9hzQRGJr1sKnXW
	 5vtRkHYYeSvkAvsUBE1yoTYklOJaWuZBmHX68KzWMxKR3h1nvwxujhMiVnnT3k0gdrEWJ
	 YpZpJSQJpLyUM37hsP39Xcd93HZQYrWuaJBtW5tladQwgl1jSF6LjSazXUawz713l0w/X
	 BNznynxIBUbkXu5nnDehqqgfG6ivUYkN4KlwjsLqogtpPCRZ++/lnvOo4Y8rM5bOZtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8pvKlBi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22265606A31A;
	Fri, 25 Dec 2026 13:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8pvKlBi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798204697;
	b=BbkLrffYAyQEgUIsPL5VudQOVssH1FmQDuZe0J66kBWdV4AL0xFXyKNgNLS7/OOGtA5g
	 GZr7+bYrQMMTL9kyzpNaleIbarFyWNH1kImvfMHG89W0IgqmKcaiCE9OG590cFFzdgaLG
	 zk/W7SiKxyBL0ClJyTxo17Aycz2nAmxvN1gdMDahf/EoQJyatyps/KNzlaMy4csw22L0Z
	 TyBfXR0g1el678xRkP7oZ3ELG8sqdv+60+yXE0Nfj/818wwhbdx3+9FB+QF1zmLru7pQO
	 jQO52EEwkS/QJWVaZBOP1mNRM3qjw+1ERPiBU7fp49oZrLOA0fy4jtk0nkN/GUEK1Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798204697;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f+QcVikOetXynQFaynFV8IclTJOi8hjgMs8KaB40Owc=;
	b=jint53l5huxSQmr4DaUDzl/ngu400wm26JCdey0RHlK38FeEOpm0UDc022qXa9h/Tes5
	 PGa6DUwr1nHO//rLP3u7OOBPs1l4Ae6mDKEj/JZbasDEcEYKbiRR/7oHXODphi+RGiaj5
	 we2rAbhvMbdItq4XSJMQBiVQZg9bgupqXaWMqgex0PY1NmxKJsfYbQt60rnNQNP6PG+XS
	 R0LraFsFXqR7nnfAq4HbjRLptCqpRgYfwd+IMYaU6AdVCokNHR7uAHRyG5pUHUZvXliXD
	 DQEfRNVN53crhSg0Hv3+WadARqM3y4jYFJHQ8dD/55i68r1O/7bWjukQW2iCwBAKXTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 498F01F000DA;
	Fri, 25 Dec 2026 13:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798204696;
	bh=f+QcVikOetXynQFaynFV8IclTJOi8hjgMs8KaB40Owc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=e8pvKlBi9iLaq7/leWKuQLwSOPSzRb6on3MOT7QGybhp6vNeFZdUEs6/jpNo1z9xW
	 jCnCm1QvyvPYcf72PA+VkwKhiIxEh78axPHx7eKAre6OzVuvwljEIv0/5NFR7u7MLv
	 HOKmYcH9JHBSRSfDD14PxtaS8TVIrSgWnqCBxLDJ8ugMGi2/0yR+3rPdQEC9WUhM0i
	 TrMee0D0PZpnL1QMIaa6/AejURAxgNSt19UL0G5Cx6I9mb3BF91tc8EblLVuzvbVLL
	 BcqmnwWLmVxa/IJYNbl1FEpiv4qI9ppo6HRTnO3OMz6qx8ZE0ArvCsdHg1gfkQ+3DF
	 fNE76XQu/c/Vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C237357990;
	Fri, 25 Dec 2026 13:18:15 +0000 (UTC)
From: =?utf-8?q?Cl=C3=A9ment_Smagghe_via_B4_Relay?= <devnull+cle.smagghe.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 14:18:01 +0100
Subject: [PATCH] HID: nintendo: read user stick calibration the way the
 console does
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-nintendo-stick-cal-v1-1-e16588fb1b48@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2oE2xWL9FXGRx8SOykQyUQql/
 26iy3O552yglJkUzt0GmT6snKTCcOjAL1ZuhBwqg+nNNBhzRGEpJCGhFvYP9PaJcz+G6WTHmWK
 AKr4yRV5/0cv1z/p2d/KlldrDWSV02Ypf2hRTRqG1wL5/ARswOqiRAAAA
X-Change-ID: 20261225-nintendo-stick-cal-903d68a39efd
To: "Daniel J. Ogorchock" <djogorchock@gmail.com>, 
 Vicki Pfau <vi@endrift.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Cl=C3=A9ment_Smagghe?= <cle.smagghe@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798204695; l=7081;
 i=cle.smagghe@gmail.com; s=kernel; h=from:subject:message-id;
 bh=9xOvCragRg7wmUAbiZQGTSHhLxFapI/dUbTRpLTm1KE=;
 b=54if0iUWPaPv/1E6ebE+Wfe8u67SXPXXGydN9shPuZPd9anTdyVydh6eoTMTvwOtf0r0vQXRx
 XUFKJqGMGH0Dzy8Yhg4rBqPvpy8SKvdQ/ARteaxSB40+FYySmlIc81L
X-Developer-Key: i=cle.smagghe@gmail.com; a=ed25519;
 pk=+6DB+ouu2gM8f1rGlbaTQP3+zsesl8Uzwid2BzvAmq4=
X-Endpoint-Received: by B4 Relay for cle.smagghe@gmail.com/kernel with
 auth_id=1995
X-Original-From: =?utf-8?q?Cl=C3=A9ment_Smagghe?= <cle.smagghe@gmail.com>
Reply-To: cle.smagghe@gmail.com
Content-Transfer-Encoding: 8bit

From: Clément Smagghe <cle.smagghe@gmail.com>

Some third-party controllers pose as a Nintendo Switch Pro Controller
(057e:2009), but have no real SPI flash: they only emulate it for the
reads that the console does.

The driver reads the user calibration of a stick in two steps, the 2 byte
magic and then the 9 bytes of data that follow it. A ShanWan pad
(0079:181c when not in Switch mode) handles these reads as follows:

  0x8010, 2 bytes (left magic):  no answer
  0x801b, 2 bytes (right magic): magic is present
  0x801d, 9 bytes (right data):  unrelated data

  nintendo 0003:057E:2009.0002: failed reading SPI flash; ret=-110
  nintendo 0003:057E:2009.0002: using factory cal for left stick
  nintendo 0003:057E:2009.0002: using user cal for right stick

So the probe waits 2 seconds for the left stick, and the right stick gets
a center of 15/1555 instead of 2048/2048. That passes the plausibility
check, but the right stick reports 32767/-11620 at rest and can't go
fully left or down: X stops at -3276 and Y at 13095.

The console reads the user calibration of both sticks at once, 24 bytes
from 0x8010 [1]. This pad answers that with a valid calibration for each
stick, so do the same. Controllers with a real flash return the same data
as before, in 1 to 3 requests instead of 4.

Tested on 7.3.10 with the ShanWan pad over USB: both sticks have their
full range, and the probe no longer times out. I don't have a genuine
controller. With one emulated through uhid, for each combination of user
and factory calibration, the stick positions are the same with and
without this patch.

Claude Code was used to find the cause, and to write this patch and the
emulated controller.

Link: https://github.com/Brikwerk/nxbt/blob/master/docs/Example%20Pairing%20Session.md [1]
Fixes: 83d640c4f8f8 ("HID: nintendo: add support for reading user calibration")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Clément Smagghe <cle.smagghe@gmail.com>
---
HID: nintendo: read user stick calibration the way the console does
---
 drivers/hid/hid-nintendo.c | 73 +++++++++++++++++++++++++++++++---------------
 1 file changed, 50 insertions(+), 23 deletions(-)

diff --git a/drivers/hid/hid-nintendo.c b/drivers/hid/hid-nintendo.c
index 532ea1e19..9b83ddf44 100644
--- a/drivers/hid/hid-nintendo.c
+++ b/drivers/hid/hid-nintendo.c
@@ -126,6 +126,10 @@
 #define JC_CAL_USR_RIGHT_DATA_ADDR	 0x801D
 #define JC_CAL_STICK_DATA_SIZE \
 	(JC_CAL_USR_LEFT_DATA_END - JC_CAL_USR_LEFT_DATA_ADDR + 1)
+/* The console reads the user calibration of both sticks at once, with this size */
+#define JC_CAL_USR_STICKS_SIZE		 24
+#define JC_CAL_USR_RIGHT_OFFSET \
+	(JC_CAL_USR_RIGHT_MAGIC_ADDR - JC_CAL_USR_LEFT_MAGIC_ADDR)
 
 /* SPI storage addresses of factory calibration data */
 #define JC_CAL_FCT_DATA_LEFT_ADDR	 0x603d
@@ -1101,7 +1105,9 @@ static int joycon_check_for_cal_magic(struct joycon_ctlr *ctlr, u32 flash_addr)
 	return reply[0] != JC_CAL_USR_MAGIC_0 || reply[1] != JC_CAL_USR_MAGIC_1;
 }
 
-static int joycon_read_stick_calibration(struct joycon_ctlr *ctlr, u16 cal_addr,
+/* raw_cal is the user calibration, or NULL to read the factory calibration */
+static int joycon_read_stick_calibration(struct joycon_ctlr *ctlr, u8 *raw_cal,
+					 u16 fct_addr,
 					 struct joycon_stick_cal *cal_x,
 					 struct joycon_stick_cal *cal_y,
 					 bool left_stick)
@@ -1110,13 +1116,15 @@ static int joycon_read_stick_calibration(struct joycon_ctlr *ctlr, u16 cal_addr,
 	s32 x_min_below;
 	s32 y_max_above;
 	s32 y_min_below;
-	u8 *raw_cal;
-	int ret;
+	int ret = 0;
 
-	ret = joycon_request_spi_flash_read(ctlr, cal_addr,
-					    JC_CAL_STICK_DATA_SIZE, &raw_cal);
-	if (ret)
-		return ret;
+	if (!raw_cal) {
+		ret = joycon_request_spi_flash_read(ctlr, fct_addr,
+						    JC_CAL_STICK_DATA_SIZE,
+						    &raw_cal);
+		if (ret)
+			return ret;
+	}
 
 	/* stick calibration parsing: note the order differs based on stick */
 	if (left_stick) {
@@ -1177,30 +1185,48 @@ static void joycon_use_default_calibration(struct hid_device *hdev,
 	cal_x->min = cal_y->min = DFLT_STICK_CAL_MIN;
 }
 
+/* Returns the calibration that follows the magic, or NULL if there is no magic */
+static u8 *joycon_find_user_calibration(u8 *data)
+{
+	if (data[0] != JC_CAL_USR_MAGIC_0 || data[1] != JC_CAL_USR_MAGIC_1)
+		return NULL;
+
+	return data + JC_CAL_USR_MAGIC_SIZE;
+}
+
 static int joycon_request_calibration(struct joycon_ctlr *ctlr)
 {
-	u16 left_stick_addr = JC_CAL_FCT_DATA_LEFT_ADDR;
-	u16 right_stick_addr = JC_CAL_FCT_DATA_RIGHT_ADDR;
+	u8 usr_cal[JC_CAL_USR_STICKS_SIZE];
+	u8 *left_usr_cal = NULL;
+	u8 *right_usr_cal = NULL;
+	u8 *reply;
 	int ret;
 
 	hid_dbg(ctlr->hdev, "requesting cal data\n");
 
-	/* check if user stick calibrations are present */
-	if (!joycon_check_for_cal_magic(ctlr, JC_CAL_USR_LEFT_MAGIC_ADDR)) {
-		left_stick_addr = JC_CAL_USR_LEFT_DATA_ADDR;
-		hid_info(ctlr->hdev, "using user cal for left stick\n");
-	} else {
-		hid_info(ctlr->hdev, "using factory cal for left stick\n");
-	}
-	if (!joycon_check_for_cal_magic(ctlr, JC_CAL_USR_RIGHT_MAGIC_ADDR)) {
-		right_stick_addr = JC_CAL_USR_RIGHT_DATA_ADDR;
-		hid_info(ctlr->hdev, "using user cal for right stick\n");
-	} else {
-		hid_info(ctlr->hdev, "using factory cal for right stick\n");
+	/*
+	 * Check if user stick calibrations are present. Read them the way the
+	 * console does, both at once: some third-party controllers don't have
+	 * a real flash, and answer other reads with unrelated data or not at
+	 * all.
+	 */
+	ret = joycon_request_spi_flash_read(ctlr, JC_CAL_USR_LEFT_MAGIC_ADDR,
+					    JC_CAL_USR_STICKS_SIZE, &reply);
+	if (!ret) {
+		/* the next request overwrites the reply */
+		memcpy(usr_cal, reply, sizeof(usr_cal));
+		left_usr_cal = joycon_find_user_calibration(usr_cal);
+		right_usr_cal = joycon_find_user_calibration(usr_cal +
+							     JC_CAL_USR_RIGHT_OFFSET);
 	}
+	hid_info(ctlr->hdev, "using %s cal for left stick\n",
+		 left_usr_cal ? "user" : "factory");
+	hid_info(ctlr->hdev, "using %s cal for right stick\n",
+		 right_usr_cal ? "user" : "factory");
 
 	/* read the left stick calibration data */
-	ret = joycon_read_stick_calibration(ctlr, left_stick_addr,
+	ret = joycon_read_stick_calibration(ctlr, left_usr_cal,
+					    JC_CAL_FCT_DATA_LEFT_ADDR,
 					    &ctlr->left_stick_cal_x,
 					    &ctlr->left_stick_cal_y,
 					    true);
@@ -1212,7 +1238,8 @@ static int joycon_request_calibration(struct joycon_ctlr *ctlr)
 					       "left", ret);
 
 	/* read the right stick calibration data */
-	ret = joycon_read_stick_calibration(ctlr, right_stick_addr,
+	ret = joycon_read_stick_calibration(ctlr, right_usr_cal,
+					    JC_CAL_FCT_DATA_RIGHT_ADDR,
 					    &ctlr->right_stick_cal_x,
 					    &ctlr->right_stick_cal_y,
 					    false);

---
base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
change-id: 20261225-nintendo-stick-cal-903d68a39efd

Best regards,
--  
Clément Smagghe <cle.smagghe@gmail.com>


