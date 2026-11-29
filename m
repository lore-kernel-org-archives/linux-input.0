Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975052;
	b=1esa3V+/XQvHlRJavdSm88xGSekCvF8rYdH8aYigeBAdR9H0WFV5kOQKjhyoTQb22A4+
	 JGw0j86DWD4yP6rDKwpMblW56Dk92bvmQKvWtqSXihhn/Vrk8kJuxEsOeGSXBBHOm0mQ+
	 G8hRV3BctWa2INwi9dTw1cYmD3+CgFhtrhQA7gTPYjDMNjSpFbULCcj3xKcAy5eh0uVSY
	 6PYQ2haV42PSnej5mkyZqxcLsH3qS4drjP9VqH3HTRGVSJlmA0RBdRy6urjM0B3DBceBo
	 WjPqtbir8oM0t/9K0aqUS2cNPrLisETHPpX49PvCyty60qHjEWluI4uGmsu2IvxvvoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975052;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=SGQgVSNt54AtG7LKXXflDNggXxH2Qh9mwfMYeXeksTU=;
	b=bhe5IWZWER/Mq+SQnzifJv3giLyUR0Catpf9CeewScC34JHECD8VX0o3hm5DYy8r9wzl
	 YxQUo4HUutEtSQlPe04vQO4Qasw21xmRbtB1gqPW3CNHxR0gK9NbwY2yvepVq7H213Ul5
	 g5P+hKmH0or9KTVBqQfjHXsX5c5mNxmPoZVd0t0MkQQ4nhHbMTmeW4zyBAJQAsN1+IvmD
	 eTh9IytZzzAkiO/6tB3+i6TE1pxHF5fNYOEEBuWgyjYtjH1CRpJHs88qAa9JL0FQA5Nzz
	 FLbmO0VkAd22MgrOzNKMphxYfzTOwlKKyA37sJ/1yCsI71AOXLIvcvDcF282vm7qEow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WHhrDixA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1542C606A6A0;
	Sun, 29 Nov 2026 17:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1542C606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WHhrDixA
ARC-Seal: i=1; a=rsa-sha256; t=1795974888; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=gWEKAyGW6ChTKrPuGNfW5MiAB15dCY4c2r2moTocaWMGJxdTDnZHeEPGdwQ2I7cr6VYJDBoD3Jo2GmJIFDdvoekEmIivRUc0Ug9QvyNvkASONiFyooFvUbnpHme2xf56PmurJABMbUy9gfRERmNA6E/lTXlUzMoWDbm4CGsjKL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795974888; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SGQgVSNt54AtG7LKXXflDNggXxH2Qh9mwfMYeXeksTU=; 
	b=Spo3xOJgH1QDs+uj+eLbos9dOQGaWlARzBNqdB5KxWocurinbeJF/H8e1Dn58BA35hY+D+itXkmCUKlrsrKcFJGb3cAwCd2FHgugc5ZjKEOruu5FA3gI9Rw4vX20NYRgf2hYeu/q/kFp6Msppr6Jqk73nDTlk3g3FCFx6XHifS4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=WHhrDixAW8TdRHXkVtQxr7l683zVNYM00ryFCFsG7nGjpABPHGZT0U4IUdLdd+0PjYG/+jdEi8Nn8eddAFU2o+R1X3v1r/zU8z2M5T/hcv7yzfUQx0ten3OC9QFrK4udv46SMzXI1xlL3B7/gWCWxkD92GRXnjJsXIWysaWi4TCDRgUzfRj0ONqJAAVrnHYt2jBr7iCb6Qx9rvsaKPaJ9bmt2xZwKyeeGe6pVIhMGqYnUc7tBKP6LLX6yA2DLy7yoersYNeDNTqGpwzwjhAc6ZCQiuwWbUJr9f9UVfihhCYEQSOCS9HgAPIhyoXk8ySptUiAtnU8IgJyWaWGA9pPSQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=SGQgVSNt54AtG7LKXXflDNggXxH2Qh9mwfMYeXeksTU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795974886790555.5272901608668;
	Sun, 29 Nov 2026 09:54:46 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 30 Nov 2026 01:52:32 +0800
Subject: [PATCH v5 08/13] HID: Add Ordinal page defines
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
Message-Id: <20261130-hid-haptic-kmod-v5-8-4903f73d8cac@rong.moe>
References: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
In-Reply-To: <20261130-hid-haptic-kmod-v5-0-4903f73d8cac@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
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
index 585b3336f4a7..7af2666ef426 100644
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

