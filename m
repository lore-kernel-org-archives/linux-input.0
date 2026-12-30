Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617766;
	b=0ZLYp8hO9uO3LH27HtTlECKGGtwixsIBOkRyINZBYFVZb6t5MRDJIKW/+X717Cc6BaJT
	 yNpfEWHG9uqZlz/MqcOnxa/7D5Fl8mhZ3/nciAo0Js+CMbBdHIsNk7Zze5knYvLBxqOyf
	 q7MQn3nn/llH3FyxamZOSKlKuSCdZx1YxphPx1Q1zFjNNp1fW9zL2/JRcRMF5NMffyQiL
	 t3Eow/yAk/PH4gvYi/KjgFuUB/zUnwuVz8DmBOVF9q0gWMaei8yL6a6ehFj4fuvL4FqK6
	 P8UxghP4gaayXCoHixOld2rRLNMSjG1uM6CBgn5QyZcCyyZkjoMB9l6t1EktzRQUhuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617766;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XY9uXqHXyy6Lh493z6IyNGDi6VzGJmB8apxPlL4WYb4=;
	b=YVuERoWIyQvwufBu1wMTsOh82NTz7nl33mEWcIFNJnRtsfZdjR2304JgXE32iidmKYKj
	 HOSf/CnOYxd2PeJgMPs5fJV/I7ih5fGxWf70smzcCsJau4QgDk0r2Ft1voiugfVas0sui
	 6Z0AumTOXqU6b3UaBlax/4ADVMa3SRjbXvynus5RQ6tZbFrYr4It1cZp6P//zaDRCOx8y
	 BbNW03dkkis7qmdGvsilcQRLMLxSU0HyT11ZrEyubWrnjn/zaSoWUKNOkGwyHNofy5W4p
	 UCZZSv5Guxto5wmFu+rIr7hBgccxUmdDxdNE+Yy3tkzLHDxtLEOXDCXfBmCARFFfUKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cVFfx1Xd;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8A6606A31F;
	Wed, 30 Dec 2026 08:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cVFfx1Xd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=XY9uXqHXyy6Lh493z6IyNGDi6VzGJmB8apxPlL4WYb4=;
	b=cVFfx1XdzUjV3dbhI8HCr8gvod5k95cJpkf84ibkfzIkHUCZxwZWe/gss1gpAP
	XR/dL/f42zE6oGSWU0vVw4ahuBGXTMQKuMbINtJXB5zK2r0fKorltd0Lzamucvlv
	A35q3qf3vAxA9mmjcMq6F0ANidohoxANjGeEJhKIVNW4M=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3l09VujRrbi41Tg--.61086S2;
	Wed, 30 Dec 2026 16:01:26 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
 sakari.ailus@linux.intel.com, i@seaslug.moe, gregkh@linuxfoundation.org,
 linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 0/6] input: Novatek NT36523 SPI touch and Y700 input
 support (RFC)
Date: Wed, 30 Dec 2026 16:01:26 +0800
Message-ID: <179861768606.17124.13496759685606759675@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3l09VujRrbi41Tg--.61086S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU4G-eUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xarr2s0ulZhPwAA3U

This is v3 of the River-authored input RFC. v2 was sent with the commit
messages missing from the email bodies; v3 includes them and restores
the complete patch subjects. No code changes from v2.

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

