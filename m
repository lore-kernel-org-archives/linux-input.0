Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462545;
	b=0RUqEjSWFtcgKRps8HiiAimaixqNEyCG93fMjW3VhBO37GLrMNHPnT4r8futt551dhzC
	 ZtVCRy9aPPrfDTzVNALEvwMmgLiHKIPQptlg1nUYRvExHJzc66S0lVgB3rlr/3elWEe7s
	 YEIKtL55alEqlCAFvFlxHoRQ6PNc8138UMlcUY26eRHgRIAmoyJBTS8fVjvT3tvh6Gss+
	 iyjJkpGkdRgzJ1y86lBu+oiaeX/xb6rR36+oQR3iko1L8O/i97Qk97+kwSFOkTOu8aO9S
	 NpqEsdvqiXFX8MXeBqv2icar8hC1ldqyy1v/tIe6JZmdHlvjTRNVaT9+AkbdSxQEyvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462545;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1FsyXIxcFnyzASQb25KrPAQ3BloRevsxQsw9mxxVt9E=;
	b=4FljGrKI1xGN1DhC9VcUqmayC3hI5qysFt9nvDx5R1v6Q/ws2CA32DKogs5zb5MlmB5u
	 T6nfEBmDEv4COtYfvtX7YjKqMA4zRNB+eCnUTJabqDmsiJRuAS7LI3/zAoeCHfx1BBlax
	 qfcLftb3VfMseqn/6wXH7UW0BYeRSa9YAnuYIAkAUwi6/8N5yajaAS/VOemDunEA5JLmB
	 LQ0aI3iOcsKEZ/3ziKvuxrMz+rY8uAsUSFwb9o8q4wA1bK7zuUpydq0WwrYL5pXxsDdoq
	 3NbaacsjTEbao4cljLHx/73TP7gmvmxqVyaSa3LcUV62KenPmy8LbA8WpYpxH6bTEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GYdkRlTo;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8DE606A683;
	Mon, 28 Dec 2026 12:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8DE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GYdkRlTo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=1FsyXIxcFnyzASQb25KrPAQ3BloRevsxQsw9mxxVt9E=;
	b=GYdkRlToPNz2lBbfyfs9RxC79QFiCw9BD+2dmOmWk6j/7S/ZtqHnDxovoLpUz4
	rMjrNQhFMbqS9IUtz01jdWPd8hT4LpFMCqPuyN7bKfmDZajzXvkJj9KawtDyXlu/
	blhX35JxRRbzHkh27fqTbWzENdOEgKEZ0SZrBugR3itV8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnJzUoXDJr2vdqTA--.1706S2;
	Mon, 28 Dec 2026 20:55:05 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org,
	j@metarealtyinc.ca,
	sakari.ailus@linux.intel.com,
	i@seaslug.moe,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/6] [RFC PATCH 0/9] input: Novatek NT36523 SPI touch and Y700 input support (RFC)
Date: Mon, 28 Dec 2026 20:55:00 +0800
Message-ID: <river-07-input-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnJzUoXDJr2vdqTA--.1706S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU4SfYDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wmIjGsyXCnRoAAA37

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

[RFC PATCH 0/9] input: Novatek NT36523 SPI touch and Y700 input support (RFC)

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

