Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649980;
	b=joVio6y81JlLGzDhaUxe06vCUAHXkMVO/dOHPEX68AOr360biNrSyy7x3EPzaS+NI6mn
	 v8GuZm/bVWTncIVMG17l9aoCsh/+YqK3romArBYJDuCmRhB1287xhdyaaMvLUjMqAcGnK
	 2YXh/M+ovIsa14kCrkSHZYioZXpbMck391YAEbVUaGVfqKSCIvGHHsM9S41mqnwysYQ55
	 G7JP7aKdcyyoiyGBpTOKSXdMlTKFPuvt/fss2KsuoKohTGr4C6+J4PFgD3erGXSXSePMF
	 UNmbmwMXXc6M4I/2Pa1XhD9jWbUKQSXW5krA3fgI8RAJUPENifzwF+xbaOH3CQOUOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649980;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NFaWbBjSNMjAE+TPwC+vbHHp+QvB6AIHB5dX/fHULyk=;
	b=1s/mVxHP80ds14JQGMZly/RUHF5s4h1WZDU5eDdV9B8OHv27qr9GkIhOIAFw7qnjtdkj
	 j+GyQdDQLyFQf02BPnvOUipnrXTxRMLua69hf9OhPbYHzzG8zSIpYaMrhL5y1vLXU22al
	 WKPIpMp4eZk8W7ODS0M3jQvsib19ybWCL/DyzBCWuqvlqWXMrMK92ozHBSTr3ZSX18B+C
	 0A4NxOtRzniNCw3FCF1cCBTJHkPqz7Zvx3ojCvsCK79xtM8bUESeyZoh6F14hqBF4jYz+
	 HfclpzBdKPoukehPDkbaVx06tu4WMZz3w2IKe0LF/1swFukyDNd/Q+4kKFdZLRXVVbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=Red54.com;
	spf=pass smtp.mailfrom=red54.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="ZKtaF8/k";
	arc=none smtp.remote-ip=203.205.221.231
Received: from out203-205-221-231.mail.qq.com (out203-205-221-231.mail.qq.com [203.205.221.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F9B606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 13:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=Red54.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=red54.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZKtaF8/k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796649969; bh=NFaWbBjSNMjAE+TPwC+vbHHp+QvB6AIHB5dX/fHULyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKtaF8/kHgXJ0iS6C0eebIbp+v00DiXIdpxQYh4xMjmp7bZGbGSLOyJ6eLyRqqcJW
	 nHHbV3pcNxjwDR/6FOCEJ0H++8X8GDCmUAxbNgmfjgGTMhu8TPIEejvuIhUbITs0OA
	 ASe3J7xBnss6J8IB3GFZpvcW1fCwySxiFK1ME0D4=
Received: from mail.red54.com ([139.99.8.57])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 67A2C6E7; Mon, 07 Dec 2026 21:25:58 +0800
X-QQ-mid: xmsmtpt1796649958t0quwmo4p
Message-ID: <tencent_FD29B08EF6AF27C49AFF0FE1B9AD1DFD6705@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5SJdyKRmq7ZXtnffv2/I1g6Q1Qts/D9eJ8vMk1+pOOCy5OowT/y
	 Ojnh164VLDgBQ59JYim2VCNSfScFD/h735E8+gBKt26p4H8CFroaetXkZzzltPeP5n4XVb+CZxZl
	 O/ntdjMGqvtZxzbroeYYYiEalnSz7MP+ZJBi6rFbwDXBGCWAInnZusohkVsFKTeiEzc4iXADw/Gr
	 w8iTQWta7EQL+qwyXDZ55wUFhKWM6147MEYfLFvZ4ATJ5iDHFNh1sonGYDCCDASO8NSb8eP4NDeR
	 qcju9F32m1wN16hGBS8NYSVzh1sXurWVJ+/8zGzu19w+8NSUUtCY75DtgXHLe2xNz1j/GVBrMbWG
	 sfklIujrNY5aTPV71Bgf14oglfTHf0OWzSt5FNUcmPtey32S5Vd7ouXqL5+NGQBnXjRV4p+x/n5e
	 0lviPlihuZFCubGsQChnhDXwgzgd26i/fwiuhYlRAuSRTK2n+KZw/t9UcVlCKqGIw/ij480HHbUK
	 WuKz0H1WN9+X+aKu2joc1clFu0LPG7MpLCu9OIbFRLhqzx60F7GjRK+JSNyQy0sLJgtVVyyP5Qb5
	 G1J1qxzXWqWh9ZZYlwvPWJMpvfve1sHQKOHB6rdCesOybgQdK/FrMFT/WKaEKihNF5DzysPsIbd0
	 riZ/XZM63jynr1HpEDRO3DiM+TRgOGZ171eHU/6OhtToL5DAd7kX6Hzdx94Um31mzETQlD23zw6s
	 pN+PDhFtOiUNYEBp2HIs87epEa4mV0a+N8Uwtp2rRGG5bZ7UJqkkUKq0N6Nbo53e0wu678vfgKtn
	 F9plFDvNKLTS4p4VSU4auTGt8PLGW5JsaFvZpZ0wPrzPK36FDi7DjnAtIDVt54Z/sLrAAhlFACuf
	 ikRHGQliC1sUuQ2ACst1IbxlDjkjvEefwRZa0Y/c78krPWa0zrjBu0YnpQZCUribIqJ3bYCrVAmt
	 NWMftMREath4Qv5+EQmzqJLw5h0BIEhNnB0dJxxYB+e2bW9sWnDgqgY5aZB4rqqJN2WnaUxu2Bfi
	 H2KAJCuw4C9EX3R7SCN72gXpgB/3PJpseb0vJboPidXDZ6YGyZeQ1/mWj4zmbOknmZNgpOwdkNB7
	 n5TJlFDUm/3DDZXpkSTu8b8AP5dMJXpz3NR9fXciPQ5j0tHykK+Py5cA8/Rwq0pxkxY5qZH7YKGL
	 rYXw0+d5+x2WG9Pg4gVT9BTaOt
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
Sender: yeking@red54.com
From: Yeking@Red54.com
To: andriy.shevchenko@linux.intel.com
Cc: Yeking@Red54.com,
	bentiss@kernel.org,
	hansg@kernel.org,
	jikos@kernel.org,
	linux-input@vger.kernel.org
Subject: Re: [PATCH v1 1/1] i2c-hid: acpi-prp0001: Fix the OF ID table handling and related
Date: Mon,  7 Dec 2026 13:25:55 +0000
X-OQ-MSGID: <20261207132555.49485-1-Yeking@Red54.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
References: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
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

Hi Andy,

I'd push back on "a comment to shut Sashiko up with unclear reason why".
That comment names a specific, checkable mechanism:
with CONFIG_OF=n, i2c_device_match() (drivers/i2c/i2c-core-base.c) falls through to i2c_match_id() on client->name,
which acpi_set_modalias() (drivers/acpi/bus.c) derives from the single "hid-over-i2c" in _DSD.
It answered the review at
https://lore.kernel.org/all/20260609110608.3F4C21F00898@smtp.kernel.org/
The "non-functional" claim there simply overlooked the i2c_match_id() step in i2c_device_match().
"unclear reason why" does not hold, and "shut Sashiko up" attributes a motive the thread does not record.

On folding this into i2c-hid-of.c: that approach was tried as a 3-patch
series and objected to in review by Benjamin Tissoires (HID maintainer).
https://lore.kernel.org/all/aiAW9sSLVqmT6l87@beelink/

Regards,
Zhibang

