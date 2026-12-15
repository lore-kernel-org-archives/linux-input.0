Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303056;
	b=kZglSNYHcAWW41hSb98xkm6COWF1LSuGREcaVaUyueuxfia5aKW/12xfHuZ3UXN23aPA
	 BXPlGsCzhVMtjONeAMycn1k6oqTjwbwCsm7wKpCf911/hr+DL6eEpnSebdNX+5VWt18/w
	 /3Gu2sTJlma/ROBDcoXM1MzYJiuhYdwCjr6Sc+txhKOg4CC+ttM5PqsWlN7siRav9pBYJ
	 rDlJjdX6IXIoBxtfe1dCjQ7+LxHS/cccx93pv5aKKII19IJ+sApmGKH9SalvvR8iKuk3V
	 JSA+VYv/kamOWFzm4GF5BLlixqczUfU8Z/iX71AOVWYK/dOaywCQPI/Rjg0NjCtzSyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303056;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=geIDxTbr9LcGuapqOLQ1e/dinnfNenxWEpOJUG3R2DI=;
	b=3DAnSI76s+59yG/ad4TKOXomSgqMlIS/tiyqOifGNZdFk9NRxO611Ndwf9gymCa6Wkk/
	 TND3tUT8qrdtoGDjqdyJ8IH8IHhH36V+/Vjho3Lj4AYK5/sz5+lkC/eo96w9TE36X0iLu
	 Kk8j1htyt2WKm6+0Kg/R473toIgBlpp8KVDkFwPfa9z/8dcttptQW5xn6MKnIyZVmBzoI
	 01Rxku2gMnrh0WhvfjlKErWGfw0mFrNCutKxpwuJLlZl/9sDDst6xY8rhfKA2sJq0Lyws
	 fbBBbzRSEMzgUE6KLHx3zjJ9zW6pr4+6Ztq6Wvjm1uzfu4wMl0u3lh0NuBqm7q/ZjuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igEG9T1a;
	arc=none smtp.remote-ip=95.215.58.141
Received: from mta1.migadu.com (out-141.mta1.migadu.com [95.215.58.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3423C606A692
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 02:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3423C606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igEG9T1a
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xhB8XldsYurO7bFyawAgd6F0ktq+2cXl65c0oluykRQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797303054; v=1; x=1797907854;
 b=igEG9T1ann3GubGPI+OCP13OqGq7uAQl/kDDd3cMiZc8fJ5Vbbde9wBJvcL6r5wC8Q4hyaTS
 A656VHQ1JJ9oJ5Bx5Qxp0zbF7FRdLqGjTf0HvULVErgNy3ddwVAqz0jeicAfdotOLRMik02GDQZ
 PgUMir/tsYpN85ZoTfhSzNxk=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e642d834083a8a2f;
	Tue, 15 Dec 2026 02:50:54 +0000
X-Mizu-Trace-ID: e642d834083a8a2f
X-Migadu-Flow: FLOW_OUT
From: Denis Benato <denis.benato@linux.dev>
To: linux-kernel@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	"Benjamin Tissoires" <bentiss@kernel.org>,
	"Jiri Kosina" <jikos@kernel.org>,
	"Luke D . Jones" <luke@ljones.dev>,
	"Mateusz Schwartz" <matthew.schwartz@linux.dev>,
	"Denis Benato" <benato.denis96@gmail.com>,
	"Jonathan LoBue" <jlobue10@gmail.com>,
	"Khamunetri Clark" <khamunetriclark@gmail.com>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	"Joshua Leivenzon" <hacker1024@users.sourceforge.net>,
	"Nathan Chancellor" <nathan@kernel.org>,
	=?UTF-8?q?Rebecca=20Mara=20M=C3=BCller?= <rebecca.mara@posteo.de>,
	"Ivan Levchenko" <me@livan.pro>,
	"Corentin Chary" <corentin.chary@gmail.com>,
	"Hans de Goede" <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Denis Benato <denis.benato@linux.dev>
Subject: [PATCH v19 03/20] HID: asus: map vendor hotkeys through a macro
Date: Tue, 15 Dec 2026 02:50:29 +0000
Message-ID: <20261215025046.275202-4-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215025046.275202-1-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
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

Generate each switch arm in asus_input_mapping() with ASUS_MAP_KEY()
instead of writing "case ...: asus_map_key_clear(...); break;" on one
line. The conversion is purely mechanical and totally equivalent; it is
done so checkpatch.pl stops complaining about trailing statements and
the code conforms to modern kernel style. Adding a key is now a single
ASUS_MAP_KEY() entry.

Signed-off-by: Denis Benato <denis.benato@linux.dev>
---
 drivers/hid/hid-asus.c | 112 ++++++++++++++++++++++-------------------
 1 file changed, 61 insertions(+), 51 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index ebe67ad4c185..9d47b2aca5d6 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -1433,6 +1433,16 @@ static int asus_input_configured(struct hid_device *hdev, struct hid_input *hi)
 
 #define asus_map_key_clear(c)	hid_map_usage_clear(hi, usage, bit, \
 						    max, EV_KEY, (c))
+
+/*
+ * Generate one switch arm per key. This keeps every case on its own line,
+ * which is what checkpatch.pl requires (no trailing statements) and what
+ * modern kernel style expects; a new key is a single ASUS_MAP_KEY() entry.
+ */
+#define ASUS_MAP_KEY(usage_id, key) \
+	case usage_id: \
+		asus_map_key_clear(key); \
+		break
 static int asus_input_mapping(struct hid_device *hdev,
 		struct hid_input *hi, struct hid_field *field,
 		struct hid_usage *usage, unsigned long **bit,
@@ -1463,41 +1473,41 @@ static int asus_input_mapping(struct hid_device *hdev,
 	/* ASUS-specific keyboard hotkeys and led backlight */
 	if ((usage->hid & HID_USAGE_PAGE) == HID_UP_ASUSVENDOR) {
 		switch (usage->hid & HID_USAGE) {
-		case 0x10: asus_map_key_clear(KEY_BRIGHTNESSDOWN);	break;
-		case 0x20: asus_map_key_clear(KEY_BRIGHTNESSUP);		break;
-		case 0x35: asus_map_key_clear(KEY_DISPLAY_OFF);		break;
-		case 0x6c: asus_map_key_clear(KEY_SLEEP);		break;
-		case 0x7c: asus_map_key_clear(KEY_MICMUTE);		break;
-		case 0x82: asus_map_key_clear(KEY_CAMERA);		break;
-		case 0x85: asus_map_key_clear(KEY_CAMERA);		break;
-		case 0x86: asus_map_key_clear(KEY_PROG1);	break; /* MyASUS key */
-		case 0x88: asus_map_key_clear(KEY_RFKILL);			break;
-		case 0xb5: asus_map_key_clear(KEY_CALC);			break;
-		case 0xc4: asus_map_key_clear(KEY_KBDILLUMUP);		break;
-		case 0xc5: asus_map_key_clear(KEY_KBDILLUMDOWN);		break;
-		case 0xc7: asus_map_key_clear(KEY_KBDILLUMTOGGLE);	break;
-		case 0x4e: asus_map_key_clear(KEY_FN_ESC);		break;
-		case 0x7e: asus_map_key_clear(KEY_EMOJI_PICKER);	break;
-
-		case 0x8b: asus_map_key_clear(KEY_PROG1);	break; /* ProArt Creator Hub key */
-		case 0x5f: asus_map_key_clear(KEY_PROG2);	break; /* S-shaped programmable key */
-		case 0x6b: asus_map_key_clear(KEY_F21);		break; /* ASUS touchpad toggle */
-		case 0x38: asus_map_key_clear(KEY_PROG1);	break; /* ROG key */
-		case 0xba: asus_map_key_clear(KEY_PROG2);	break; /* Fn+C ASUS Splendid */
-		case 0x5c: asus_map_key_clear(KEY_PROG3);	break; /* Fn+Space Power4Gear */
-		case 0x99: asus_map_key_clear(KEY_PROG4);	break; /* Fn+F5 "fan" symbol */
-		case 0xae: asus_map_key_clear(KEY_PROG4);	break; /* Fn+F5 "fan" symbol */
-		case 0x92: asus_map_key_clear(KEY_CALC);	break; /* Fn+Ret "Calc" symbol */
-		case 0xb2: asus_map_key_clear(KEY_PROG2);	break; /* Fn+Left previous aura */
-		case 0xb3: asus_map_key_clear(KEY_PROG3);	break; /* Fn+Left next aura */
-		case 0x6a: asus_map_key_clear(KEY_F13);		break; /* Screenpad toggle */
-		case 0x4b: asus_map_key_clear(KEY_F14);		break; /* Arrows/Pg-Up/Dn toggle */
+		ASUS_MAP_KEY(0x10, KEY_BRIGHTNESSDOWN);
+		ASUS_MAP_KEY(0x20, KEY_BRIGHTNESSUP);
+		ASUS_MAP_KEY(0x35, KEY_DISPLAY_OFF);
+		ASUS_MAP_KEY(0x6c, KEY_SLEEP);
+		ASUS_MAP_KEY(0x7c, KEY_MICMUTE);
+		ASUS_MAP_KEY(0x82, KEY_CAMERA);
+		ASUS_MAP_KEY(0x85, KEY_CAMERA);
+		ASUS_MAP_KEY(0x86, KEY_PROG1); /* MyASUS key */
+		ASUS_MAP_KEY(0x88, KEY_RFKILL);
+		ASUS_MAP_KEY(0xb5, KEY_CALC);
+		ASUS_MAP_KEY(0xc4, KEY_KBDILLUMUP);
+		ASUS_MAP_KEY(0xc5, KEY_KBDILLUMDOWN);
+		ASUS_MAP_KEY(0xc7, KEY_KBDILLUMTOGGLE);
+		ASUS_MAP_KEY(0x4e, KEY_FN_ESC);
+		ASUS_MAP_KEY(0x7e, KEY_EMOJI_PICKER);
+
+		ASUS_MAP_KEY(0x8b, KEY_PROG1); /* ProArt Creator Hub key */
+		ASUS_MAP_KEY(0x5f, KEY_PROG2); /* S-shaped programmable key */
+		ASUS_MAP_KEY(0x6b, KEY_F21); /* ASUS touchpad toggle */
+		ASUS_MAP_KEY(0x38, KEY_PROG1); /* ROG key */
+		ASUS_MAP_KEY(0xba, KEY_PROG2); /* Fn+C ASUS Splendid */
+		ASUS_MAP_KEY(0x5c, KEY_PROG3); /* Fn+Space Power4Gear */
+		ASUS_MAP_KEY(0x99, KEY_PROG4); /* Fn+F5 "fan" symbol */
+		ASUS_MAP_KEY(0xae, KEY_PROG4); /* Fn+F5 "fan" symbol */
+		ASUS_MAP_KEY(0x92, KEY_CALC); /* Fn+Ret "Calc" symbol */
+		ASUS_MAP_KEY(0xb2, KEY_PROG2); /* Fn+Left previous aura */
+		ASUS_MAP_KEY(0xb3, KEY_PROG3); /* Fn+Left next aura */
+		ASUS_MAP_KEY(0x6a, KEY_F13); /* Screenpad toggle */
+		ASUS_MAP_KEY(0x4b, KEY_F14); /* Arrows/Pg-Up/Dn toggle */
 		/* Keep unique: the Zenbook Duo keyboard also pairs with other laptops */
-		case 0x9c: asus_map_key_clear(KEY_F19);		break; /* Screen swap */
-		case 0xa5: asus_map_key_clear(KEY_F15);		break; /* ROG Ally left back */
-		case 0xa6: asus_map_key_clear(KEY_F16);		break; /* ROG Ally QAM button */
-		case 0xa7: asus_map_key_clear(KEY_F17);		break; /* ROG Ally ROG long-press */
-		case 0xa8: asus_map_key_clear(KEY_F18);		break; /* ROG Ally ROG long-press-release */
+		ASUS_MAP_KEY(0x9c, KEY_F19); /* Screen swap */
+		ASUS_MAP_KEY(0xa5, KEY_F15); /* ROG Ally left back */
+		ASUS_MAP_KEY(0xa6, KEY_F16); /* ROG Ally QAM button */
+		ASUS_MAP_KEY(0xa7, KEY_F17); /* ROG Ally ROG long-press */
+		ASUS_MAP_KEY(0xa8, KEY_F18); /* ROG Ally ROG long-press-release */
 
 		default:
 			/* ASUS lazily declares 256 usages, ignore the rest,
@@ -1511,23 +1521,23 @@ static int asus_input_mapping(struct hid_device *hdev,
 
 	if ((usage->hid & HID_USAGE_PAGE) == HID_UP_MSVENDOR) {
 		switch (usage->hid & HID_USAGE) {
-		case 0xff01: asus_map_key_clear(BTN_1);	break;
-		case 0xff02: asus_map_key_clear(BTN_2);	break;
-		case 0xff03: asus_map_key_clear(BTN_3);	break;
-		case 0xff04: asus_map_key_clear(BTN_4);	break;
-		case 0xff05: asus_map_key_clear(BTN_5);	break;
-		case 0xff06: asus_map_key_clear(BTN_6);	break;
-		case 0xff07: asus_map_key_clear(BTN_7);	break;
-		case 0xff08: asus_map_key_clear(BTN_8);	break;
-		case 0xff09: asus_map_key_clear(BTN_9);	break;
-		case 0xff0a: asus_map_key_clear(BTN_A);	break;
-		case 0xff0b: asus_map_key_clear(BTN_B);	break;
-		case 0x00f1: asus_map_key_clear(KEY_WLAN);	break;
-		case 0x00f2: asus_map_key_clear(KEY_BRIGHTNESSDOWN);	break;
-		case 0x00f3: asus_map_key_clear(KEY_BRIGHTNESSUP);	break;
-		case 0x00f4: asus_map_key_clear(KEY_DISPLAY_OFF);	break;
-		case 0x00f7: asus_map_key_clear(KEY_CAMERA);	break;
-		case 0x00f8: asus_map_key_clear(KEY_PROG1);	break;
+		ASUS_MAP_KEY(0xff01, BTN_1);
+		ASUS_MAP_KEY(0xff02, BTN_2);
+		ASUS_MAP_KEY(0xff03, BTN_3);
+		ASUS_MAP_KEY(0xff04, BTN_4);
+		ASUS_MAP_KEY(0xff05, BTN_5);
+		ASUS_MAP_KEY(0xff06, BTN_6);
+		ASUS_MAP_KEY(0xff07, BTN_7);
+		ASUS_MAP_KEY(0xff08, BTN_8);
+		ASUS_MAP_KEY(0xff09, BTN_9);
+		ASUS_MAP_KEY(0xff0a, BTN_A);
+		ASUS_MAP_KEY(0xff0b, BTN_B);
+		ASUS_MAP_KEY(0x00f1, KEY_WLAN);
+		ASUS_MAP_KEY(0x00f2, KEY_BRIGHTNESSDOWN);
+		ASUS_MAP_KEY(0x00f3, KEY_BRIGHTNESSUP);
+		ASUS_MAP_KEY(0x00f4, KEY_DISPLAY_OFF);
+		ASUS_MAP_KEY(0x00f7, KEY_CAMERA);
+		ASUS_MAP_KEY(0x00f8, KEY_PROG1);
 		default:
 			return 0;
 		}
-- 
2.47.3

