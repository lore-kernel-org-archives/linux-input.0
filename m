Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017376;
	b=ggyiiiiJcC/BkCKAcHZkTOHI5Qi8ZQLSw0KctCjG1RP+l90mUxDr/KbZzO7hoeI5iDjr
	 JcwndljNnNBgFn21SnQ93NVoMyp6T+CMAmryOxfKvCUqivRNtYMqdkmxv1IaWjhEA0wH4
	 VXp9JPrevhsxkacMfUuvJ1kVbpqsFUSoKn/eUCYvb7h8yKZ1VMLY/5p4ojddegeLpWsDB
	 sb96YPEwrxA1iINt10BeyKTbOD45JqycvmSr8dmRZi+bIBUexJSe1AZG8hrbZxz5q6GYa
	 70pEZgV47werS2G6TtnPJPLdMycnSZYRSPKHlyd5SOhPdEMHrgjKnyLp4nPG5uXflEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a2L12XnAui6wX6jWK0CN6ND8Vd1qQzJZb4qemTE8W9A=;
	b=fI3mBGX1gpHkBCjU9DLhPg6K29erb8hHMn3XKmganPWtSb/5UYUJV0kVmLehTtbNBCjv
	 4NM/1GeeyrPfPs5yY95yTr7BjlfXzzK7IjAYjZ84m3PckqsFVr3SA3DXFydaJcFxPkQRO
	 HIZV8KfLo/KYiUL5oFJC+zbDnTVC4nI3yK8Or1pzmN+S5ptyLxYwsgcqoGloKjyHFEVbL
	 2ReKR+jYP5Ob4IZGFuPERrgYB5xintys1nLOlVNt5fmeUONXeTVPHBFtLe1UC7nBBpdQ6
	 vdgSgfmXIxlcaWzmIpfvboZIi3XUeyXGM+fWx74y2n2vuFcoxCS6VZFsFnZ5bT3Vzog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhQq33XY;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBD8606A33D
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 05:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBD8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhQq33XY
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cded697ba49so976308a12.1
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 21:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017375; x=1796622175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a2L12XnAui6wX6jWK0CN6ND8Vd1qQzJZb4qemTE8W9A=;
        b=BhQq33XYj4D1CWwAJE8cUEi6rUd5mLHoCQT7eKo3BynA5UbSpimdEUSUgyMDZdb0LX
         JGVq0wild8yept4M0NJUGRp2S0rsYDWvhEzNmlpbGRrKccdKeTMo5bJpyfBbvuB33rj0
         ozKo/foe0uC7omhr8c3cIvQPhSqfHhof5FPZcqHqvDML7c2NXzOdAXbHc+DkB7qr//UG
         eoSA2ptL4mcBnwR3PYZXOZb3TdUB4pxhldrErer95Bn1a26DV1vBsW0ieZBHblyyCB9n
         +qKdkEnsQ/POtogW2EvtKs9VnzO2ynYgjCe6h6kM16WasPeyCehGo6KdwGypsmedPn9F
         kEtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017375; x=1796622175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a2L12XnAui6wX6jWK0CN6ND8Vd1qQzJZb4qemTE8W9A=;
        b=2XpP5j/4OfCCpBO/9aUzbp1BN5UBZM0KGUdfV4hJ5V6qg7wtTJD2F64tr37ELx9Ukb
         DRMMzCeiNncPDTMDgIvRzEKEzZ7WE1NJL2yk18y88fmZEswb5WmiTg5rlBJ1rqQNVYaa
         1GsGzDnhrSF5biLwzEUGwllNiiDtdkZx9nYB9t7hkI7BV2Cy4i2pNoyKHlj7VjhQN7Tg
         Yn2brBa5K3iHbQIDr9kd1w0vQXBzRqG830mRV4Q1GFqQcFqkWY2vpL5jhR2rWNAR7T6x
         idzU8BwCcvlEjM9bQaR5KGjtYc0QwmQUYmF6mTAlLcIHiS31Gs7TGWfWWIN35cX19xwA
         dIWA==
X-Gm-Message-State: APuU4Z+kFdvSzzIcFoT55CwjIOjIu7zokN1M0nK8mLqAIRlY+jTBe2lD
	tzrdpR0vytPfzlicXHDcQVz+Uwb7k2h/fABI0e0lCb2+n8Nd4ZuNpdj3ALWvTw==
X-Gm-Gg: AZFdTZcBbfO+Sktyp430JPx4GerNcJPXGsD/pNk1rIDGObDHF9RZNGCDji4hHpx41tu
	nMK006pOMhZbrlpSCkgUO4J2Bgf2lZkz1JWbEU9k9nbB5kDqvgkiWIhSsTML8+RfHBEM6823Lry
	dDU7obQbAuFu9yaduEOqLL4n1aK0Z/yaiyIZH2uIND+Qv6eNSDhrLQRDWQJOB5aYm5Bq2WIO1tq
	G6totGJ1wfVsWLf3lTmyJ+3UONqL9gCkzJLuU2y8DfGplocyBdVimZRjbrcwzgQlbAJX+sjJcLC
	tj9/8r84wPKaOiylRV86KcUxxvcL3TFN0ro6a3Ejp9EjYBwx0pBGDlT3gJWaixbUuAfGGn46mcn
	Q/XbnvOqmIOnDn5orpfOsTPYyiqx5W4D/FycCwti4FrKlR7wF1Y8xX0HEROHimo4HLAALZFLlJ6
	R51Ni1AOUm91thfx+TFSehar3U1mv/NwbfTYqnVCElqidBBkwivoMrjkRDh+nVZFDaGpd4eLzqy
	6XsT2s5RGlH1A6yD1Car0OL6eTWoj1BkUCF6CQtkWHdzU723X3o7DGRZUrE8N/DebZYs6wBNwfh
	xeSg4E1VGvgDdwLK8gVkZu7LWbAtiLMtayoQT3yqvTZRZRPIX2FK9ff5ueeyfX6yfFgf2BRWe2R
	QydaqXj+MqW8ynSh/
X-Received: by 2002:a17:90b:4ec5:b0:3ac:7e3a:1033 with SMTP id 98e67ed59e1d1-3b41c96182bmr31481015a91.59.1796017374849;
        Sun, 29 Nov 2026 21:42:54 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm57059306a91.8.2026.11.29.21.42.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:54 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/8] Input: adi - use explicit fixed-width types and const tables
Date: Sun, 29 Nov 2026 21:42:41 -0800
Message-ID: <20261130054245.2215181-5-dmitry.torokhov@gmail.com>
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

Use explicit fixed-width u8/s8 types for the wire-decoded fields and
packet buffer in struct adi so signedness does not depend on
architecture or compiler flags. Qualify the static input code tables
as const and use unsigned char and unsigned short for the tables and
corresponding model pointers.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/joystick/adi.c | 40 ++++++++++++++++++------------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/drivers/input/joystick/adi.c b/drivers/input/joystick/adi.c
index 7eb193ca5390..a016a73cca27 100644
--- a/drivers/input/joystick/adi.c
+++ b/drivers/input/joystick/adi.c
@@ -58,21 +58,21 @@ MODULE_LICENSE("GPL");
  * Names, buttons, axes ...
  */
 
-static char adi_wmgpe_abs[] =	{ ABS_X, ABS_Y, ABS_HAT0X, ABS_HAT0Y };
-static char adi_wmi_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
-static char adi_wmed3d_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_RZ, ABS_HAT0X, ABS_HAT0Y };
-static char adi_cm2_abs[] =	{ ABS_X, ABS_Y, ABS_Z, ABS_RX, ABS_RY, ABS_RZ };
-static char adi_wmf_abs[] =	{ ABS_WHEEL, ABS_GAS, ABS_BRAKE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
+static const unsigned char adi_wmgpe_abs[] =	{ ABS_X, ABS_Y, ABS_HAT0X, ABS_HAT0Y };
+static const unsigned char adi_wmi_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
+static const unsigned char adi_wmed3d_abs[] =	{ ABS_X, ABS_Y, ABS_THROTTLE, ABS_RZ, ABS_HAT0X, ABS_HAT0Y };
+static const unsigned char adi_cm2_abs[] =	{ ABS_X, ABS_Y, ABS_Z, ABS_RX, ABS_RY, ABS_RZ };
+static const unsigned char adi_wmf_abs[] =	{ ABS_WHEEL, ABS_GAS, ABS_BRAKE, ABS_HAT0X, ABS_HAT0Y, ABS_HAT1X, ABS_HAT1Y, ABS_HAT2X, ABS_HAT2Y };
 
-static short adi_wmgpe_key[] =	{ BTN_A, BTN_B, BTN_C, BTN_X, BTN_Y, BTN_Z,  BTN_TL, BTN_TR, BTN_START, BTN_MODE, BTN_SELECT };
-static short adi_wmi_key[] =	{ BTN_TRIGGER,  BTN_TOP, BTN_THUMB, BTN_TOP2, BTN_BASE, BTN_BASE2, BTN_BASE3, BTN_BASE4, BTN_EXTRA };
-static short adi_wmed3d_key[] =	{ BTN_TRIGGER, BTN_THUMB, BTN_THUMB2, BTN_TOP, BTN_TOP2, BTN_BASE, BTN_BASE2 };
-static short adi_cm2_key[] =	{ BTN_1, BTN_2, BTN_3, BTN_4, BTN_5, BTN_6, BTN_7, BTN_8 };
+static const unsigned short adi_wmgpe_key[] =	{ BTN_A, BTN_B, BTN_C, BTN_X, BTN_Y, BTN_Z,  BTN_TL, BTN_TR, BTN_START, BTN_MODE, BTN_SELECT };
+static const unsigned short adi_wmi_key[] =	{ BTN_TRIGGER,  BTN_TOP, BTN_THUMB, BTN_TOP2, BTN_BASE, BTN_BASE2, BTN_BASE3, BTN_BASE4, BTN_EXTRA };
+static const unsigned short adi_wmed3d_key[] =	{ BTN_TRIGGER, BTN_THUMB, BTN_THUMB2, BTN_TOP, BTN_TOP2, BTN_BASE, BTN_BASE2 };
+static const unsigned short adi_cm2_key[] =	{ BTN_1, BTN_2, BTN_3, BTN_4, BTN_5, BTN_6, BTN_7, BTN_8 };
 
 struct adi_model {
 	const char *name;
-	const char *abs;
-	const short *key;
+	const unsigned char *abs;
+	const unsigned short *key;
 	unsigned char num_abs;
 	unsigned char num_key;
 };
@@ -117,17 +117,17 @@ struct adi {
 	int length;
 	int ret;
 	int idx;
-	unsigned char id;
-	char buttons;
-	char axes10;
-	char axes8;
-	signed char pad;
-	char hats;
+	u8 id;
+	u8 buttons;
+	u8 axes10;
+	u8 axes8;
+	s8 pad;
+	u8 hats;
 	const struct adi_model *model;
 	char name[ADI_MAX_NAME_LENGTH];
 	char cname[ADI_MAX_CNAME_LENGTH];
 	char phys[ADI_MAX_PHYS_LENGTH];
-	unsigned char data[ADI_MAX_LENGTH];
+	u8 data[ADI_MAX_LENGTH];
 };
 
 struct adi_port {
@@ -241,8 +241,8 @@ static inline int adi_get_bits(struct adi *adi, int count)
 static int adi_decode(struct adi *adi)
 {
 	struct input_dev *dev = adi->dev;
-	const char *abs = adi->model->abs;
-	const short *key = adi->model->key;
+	const unsigned char *abs = adi->model->abs;
+	const unsigned short *key = adi->model->key;
 	int i, t;
 
 	if (adi->ret < adi->length || adi->id != (adi_get_bits(adi, 4) | (adi_get_bits(adi, 4) << 4)))
-- 
2.56.1.839.g22a8290db9-goog

