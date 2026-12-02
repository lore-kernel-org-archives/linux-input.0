Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236673;
	b=nqJNpC+Yv8ydUV2X/5yUFltiuoBgQX1DWv12cuRj9OxOayZjynDu6AHsHbG3fFeTRJ9r
	 4b6KQFJvd456Ogqj24n377N9A8afRDCYw92VdZ1+9UWAYIL0dY4+ZYbUAydyZDEtoTt5J
	 3nz/DRGcyzDRgPILpebtJEYFHJ53VGwnhrtFSS9uLTdb4YZgVN55hdasGS+hYY9odCC2U
	 AlyTJ9p/Wcq8XOrtTBC2472+sYzcpLuOiq2aBvcwsxTZpnAkvpJg90xZS34lblMca7tE1
	 b7oIWq71IyCyyMxmoP17S7oI0k9v3AQxQIG8E0x0X/nfIuprd0qqqpCAiDWMtt60g9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236673;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=18zKj+QjipXpjsQ68sqwQNmNZruX39YQH7fMfZDEFTo=;
	b=kVjwQgMlBZdmVm77b2njKlsB9OyzYMVNqs7fHl3EBfiTUtJHCY3a+3/52HZifZ7pxlYv
	 3hWgbuNGQKnVkAZvsvFMh+KH45r70Y1FYZ/7Cnp40kp6GAW66EguHQHm4GCnr21vynC3H
	 sDgPlaGfq9uenu1pDVKARvLAsHc3uXrwnZCovhNrIEpuWtl41ENzZhLOFU6yvXzOQyrNY
	 VyNOYg4udXA0tKpkXowF5hPZE8PgiL7YRDasmj967ibOWZY8awKsaJpXzsWXXmbAHlImp
	 E+mrgC3nxdNhxhBOvIdKHhBuAeglLfIRvrED+6JumjUEYJrZqzwgkf5pb5S9XMUS13w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PSBkFibI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6A460A2611;
	Wed,  2 Dec 2026 18:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F6A460A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PSBkFibI
ARC-Seal: i=1; a=rsa-sha256; t=1796236447; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=mcEfQN62sPNz2e0T1+t+lufHFoWa7zjR1mH5KqUHm7sKiMQ5WddZNvj1Jv4p01dSpsqYQEuAXQHUHwwDFaBMZB/BJk9RaayIMlu8Gm669UNEoaY4PYvHv2koe9ty1trnYy2tIFTqesZR0fS84h8RLZInVIGrURgcQ8OMTiOsssU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236447; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=18zKj+QjipXpjsQ68sqwQNmNZruX39YQH7fMfZDEFTo=; 
	b=HGkqa/JFBeqrouns2FsH8ePEpty0n7A55zwID58hzls0c7eHggH3s7cljbnsbtkr7wO+8W1Ial3OaJo8AXnaHRrfYaiENw7nZoT/n3LNw2w+7+zw2eVNxsuzNByoQwK68wKpEUbI1+HJXm7syq9Tq2Uv3Of5PNLHkVw5HF9vbRw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=PSBkFibIqa7YxeidiD/uoJjrNw4C22mkkVxrAJyNHZIpWZxDigZP6J2v2F9Y87QEVjcfKJg5MYxIk2N8lZfXLCmC/vn93uamKEEsnRZbUZ4Sp56tJdNb97PfHjm4fdmPSxrjFyUjUj6Wh2Teua7lPys7hQEaWzo73/gxkCDS1BSd/ME6gghNb+ikteT8mlfJYfJGIygh7NLwxfdpvXqH5a38ioOwRXFgKACjbRxLjgy7EpMCvFfnYD1q7beyBwJwScVEdelMrLjuWHKVh8IAdkFkYITB9fk5p51fBGogQviC3eH159+xAotHkqYre9L3JC1gi0Ms5zEVdXFYDunafA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=18zKj+QjipXpjsQ68sqwQNmNZruX39YQH7fMfZDEFTo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796236445585610.4111256107852;
	Wed, 2 Dec 2026 10:34:05 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:24 +0800
Subject: [PATCH v6 08/13] HID: Add Ordinal page defines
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
Message-Id: <20261203-hid-haptic-kmod-v6-8-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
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

