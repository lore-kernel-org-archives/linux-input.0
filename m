Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925971;
	b=ykCrrPULLP00Z375RMxh2pwObbEjVR7igunu2O/W1ckLLCOZOZJSDISu1WeB/rf2QT0A
	 OlOXJgQPwbKkYrNolWTSyotWBgKfCOe2k+TkWz2cshvABDRhFlrSLjua+YeI/OH+G/WWh
	 CFEGUYnIDqj3yddnH4/kFdjlnx7OT569Ar1bTQ4rkckiSEF4oO4tRmJqQ4I5+0Ba6nB94
	 E5Y0TCZwG/OHE7zzyIWP+k57p78kNsRYEDfuYKe1M+rcY3DJnpuX/hldxuXVGAjeLoWgf
	 ADYYzRBsk5A3oM1V8YiQ14yy/n5hrQvM0Axnse8393bSeF9INoKrqDonYqyA9icDzAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925971;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=18zKj+QjipXpjsQ68sqwQNmNZruX39YQH7fMfZDEFTo=;
	b=zqw6ZodVAxTg1glaCqJiKFkeka8QzzP+3QrRap278vLREf4Ft2BxPkl+QRyl4b+dvM4N
	 tit256vzuaQHZe+K66pmFVJG1NzEehuABLfwHih6ukVFz2B9V4eUisd8KD1rHHYLq/1Q9
	 zPSnv5b4an3aTiL/1qGQuqAfw+BLdb71qPX9A3zeoywKp4fcJeTh1Zjf8c4+kDprGf97c
	 pj+9ALpYDcpgnp41q8oAoFWLCpqJ9Q2l417LuNgNRjBohtwuB4N+l4SMYnbRX8zquL11X
	 TMlR0S3GonVkSmSAb4WJTongPHzXg7FkjPXMxl0TVaMZXR/knyHpel83Y/7QJ/056VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=TTByM9o+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE66606A31A;
	Thu, 10 Dec 2026 18:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=TTByM9o+
ARC-Seal: i=1; a=rsa-sha256; t=1796925868; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=hDSt7cYVnNDcWxTjIx8m7PBRKOMwl68AC8B0e1Zo35c129IRYCtclS1UdhowfRFoUTHIGI51o7s6tPA2BQk4tAe6JbIT3SBJm6crqexcp3I1ndtHQZAMN/H6QBlVEmp/gOferHSRXNcfxVZY57ebol9NBBzpEk1A0GZXRO+4aHk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925868; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=18zKj+QjipXpjsQ68sqwQNmNZruX39YQH7fMfZDEFTo=; 
	b=l35sJIcYDMlBOnk4Xuz6DKYECqtoc4q7mPBQIatEtkeb81lG5WvPMD5gb0LAP5Nwzqzo3VNr5aeJCXCNJ3EnmNWAYGaDshK7oB6gWNOAJUvBAiS4mzItEvYstuf/5dnblkC2SmWxkDPFzTuS8PAbjma6ai2tNppphnq7Bsf5erY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=TTByM9o+zizqBVe/N3oSp24c6ZOTFIh6pJBewigiMSkpiTuC0UwZibvMyV9sSweklLq/BLhCjB3pk5JwJZ3WzsPlGSOImpE3DM2FsewlpC/eMawrLagq7Rnk9ddIgbZFmXNOPN1b2TXKZZxtmzUTHiEfCi3cZpkoWR1x2nhUiwWWMtOGMclCgk2wbfCXjuIx6jF9auzZ2ZGt9d0X62LvAfA3BZiZM2615M2DOKMNOtIOCPHpJ9n69ZUhnPS9KwriCl43R+SVNcFk4p0hwT5IzMOpFF7y4409VVwT4ihmIEyBWcIaxmc/SLHM+8Z0GvYKrBYu/10KtXJjpAX/FVGHtQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=18zKj+QjipXpjsQ68sqwQNmNZruX39YQH7fMfZDEFTo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179692584762847.39011623990643;
	Thu, 10 Dec 2026 10:04:07 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:19 +0800
Subject: [PATCH v8 09/15] HID: Add Ordinal page defines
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
Message-Id: <20261211-hid-haptic-kmod-v8-9-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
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

