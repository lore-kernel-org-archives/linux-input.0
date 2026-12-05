Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796496246;
	b=wYPGX27t2WokWljg6rYYYJQAbF3uSla6L+ygpPH5mGPpe/+zr9f7HQrUVZEUcxz+IJx/
	 8a6Y4MUePwBA2n6XILch7sGKIKmVQT90PewwQ4o8nBkr+H4WZwHdQgY4Yah4RN3DP5IXD
	 dmC2Ny24AhVeG2mlIgMGwdkwrcLbqnISKNKxkQoAxUcHDBADVB1HwnvQ6+VPCHaMym8o0
	 /dnuaWkPz5F+TUbqvfWIhMaVEovFfm51RCj3F3pjrhnT9Du+pYvDemzQx3n4O2V1trgMN
	 7nmkh5FsRhYVRZ5QzKygd9qqVRZ4glvDZ692gssL9Q501LQedQyAlefOqkioYjrAatA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496246;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=18zKj+QjipXpjsQ68sqwQNmNZruX39YQH7fMfZDEFTo=;
	b=zijtK7NQgw6nkWVXeoSzO59nWx2NKnf7hdnlQ1b/ZTCwDiaBzqz8sFvA9xDqz39KeL8Q
	 QSfipSJ/EKC/hgqHkSTEF0mhit0eVgNSZPucFJoRZRIffhSaKWVdJ9pejPHWEpyEkXGn/
	 OWroa+WghzV0Cp8GHk5LEH1Jxu8E71fHF8phnTMqxuHFtyqzAdhb8pZ9g4EdrQhHb1y3q
	 /mqmm+bq1IPj+7WuKs6ksYnXjAB78Vy1tc/T6gC8SuJFE3yorIKEvyqFCWSYHDkNadG4p
	 XLybdGp+8tYMzTVV8Jd9i5nCcKojcozt8WHwACsmLNuyv6llgaipJAugoF1JHzIZkvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WZegVdli;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5B9606A6B0;
	Sat,  5 Dec 2026 18:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5B9606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WZegVdli
ARC-Seal: i=1; a=rsa-sha256; t=1796496144; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Bv+TDgdIi1ugyqKstWzF0LUPU29uiOb9FDr8D6rLq8OXORMQnw60x0FUjEszQVG24qZt2ZyL8SrRqfumyT+5KYvsJef88Ld3s4HV26gHjfO42vAdlgoH5DoEvL69cA2HZxVRFAvZ3N5AMGia5WEIIsVn1C03FV3SE6HuBIk0ZNc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796496144; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=18zKj+QjipXpjsQ68sqwQNmNZruX39YQH7fMfZDEFTo=; 
	b=IRXlMo3BKOWmXA+Y69hcwgJwW2F9cmAnBdA56FNyfH/Z42aEzNgpPPC3ucOmUK0xJpiiGT6B9uUE/5FDwI6kFDQvBHewvnPAMrU2aC5PoM0xXOAfZTKVhCNmC2CmgezGMPa/pRI821p0s8IuNt5F59TJGqG9EHEktiXXf0AhCTg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=WZegVdlilYKCgH2kWTVye3xgXGE2ZJvvCK7loiPc+ayB99svRT3C5hAtV7tRpwFtTAd422zoJ7h5E2i93ra30f1yf7DG+3PUjxFRyZ6es0mhW7rOdTmbM8QDwe/e+niJYgqM5Fb0KYgJuWRbUehbUmtSCco7wEEKqvU6hoB3B0ruIX1XCn0cTrFjPc0EOaExSXWWXnWgsp2SdQIqJZwIiqNz430bSaQtfclSK9Xs3FwKW1A4TMhPbIq3QkgFEexGhOShugUM/XxYK06U85Osy3S/gg93T1tPAV89QRw/xbHzSdI5OFqWeDWfdN4C3zbl4ImPsD+mghuhyoSLfhD9Lw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=18zKj+QjipXpjsQ68sqwQNmNZruX39YQH7fMfZDEFTo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17964961433713.9183413455074287;
	Sat, 5 Dec 2026 10:42:23 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Sun, 06 Dec 2026 02:41:57 +0800
Subject: [PATCH v7 08/13] HID: Add Ordinal page defines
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-hid-haptic-kmod-v7-8-3eea47035836@rong.moe>
References: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
In-Reply-To: <20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Currently, the only macro for the HID Ordinal Page is HID_UP_ORDINAL,
which only matches the usage page itself.

This leads to inconvenience when drivers need to match both Ordinal and
non-Ordinal HID usages at once. They must use either nested switch
statements (usage pages, and then usages) or mixed if-else and switch
statements, which are hard to read and maintain.

Meanwhile, only usage 0x1-0xffff within the page is defined, and usage 0
is reserved and should be rejected, so simply matching the Ordinal page
and extracting the usage ID is essentially not the correct way to match
valid Ordinal usages.

Introduce HID_OD_MINIMUM and HID_OD_MAXIMUM to properly describe the
valid range of Ordinal usages, as well as providing HID_OD_RANGE for
switch statements to match Ordinal usages with ease.

Link: https://usb.org/sites/default/files/hut1_7.pdf
Signed-off-by: Rong Zhang <i@rong.moe>
---
 include/linux/hid.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/hid.h b/include/linux/hid.h
index 4ea9cb4b49f9..e877a6cdca48 100644
--- a/include/linux/hid.h
+++ b/include/linux/hid.h
@@ -231,6 +231,11 @@ struct hid_item {
 
 #define HID_DC_BATTERYSTRENGTH	0x00060020
 
+#define HID_OD_MINIMUM		0x000a0001
+#define HID_OD_MAXIMUM		0x000affff
+/* Use in switch statements. */
+#define HID_OD_RANGE		HID_OD_MINIMUM ... HID_OD_MAXIMUM
+
 #define HID_CP_CONSUMER_CONTROL	0x000c0001
 #define HID_CP_AC_PAN		0x000c0238
 

-- 
2.55.0

