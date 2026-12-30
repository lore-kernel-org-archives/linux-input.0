Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626236;
	b=Uy9Ayh3Lr0rNHUIiLQdpmTyxLYVodmbQaiatyNZUs5uqviuPEolDUrd+QpfRfzALPXrD
	 i+B0yal3ZdEl+dF44Pwgv6MnCHtLQFDIlSzZ5CX5UNxZ2tARW77a0/B/EOdRrNqVUsIU0
	 1ZoO2UdK803t3n5dZ+v5Zgqd/ZZTwUMyg7jPqIq8hOql+i7saGM0DgZnzBqXNC80yg93m
	 NJpv8OQKuDY5NzTC84k1SeESuwWpxomto0jI6fKGRYRYzya7hwaJOpyzaldJ8TZNZ3l22
	 pRlJ7QA6ZuShS7jGfLIESJ08xHmvngpERmDobhPx1+ddRndFjrPjT1/HVPzZE4nD9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626236;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iFq9ntNgisGue3HFV+N63t9+V9zRnZl6GNvRd9owcBA=;
	b=u8hHN/22ucjkUbrCXWzFrpmicdtb9WoJjj9WHHwNV/l8a78yZ4U2K51cZ/4q4UjeYBuX
	 dvwjz4fiiY5EqQO9fYt2Cc2iyLfuBbNmFM9RrxSOFfuFiJA/ggv+MB+ek+o5uIXvtsnIU
	 HQTp5C7gtVsk/dnB9gf0XJRwCI5eCWZRHev9d1nr04kEo+esyA+C9JFbtG7OZ0GNjcPMR
	 NZ+G5yfoGw7GyqfuVQ4R70YC7IIF617ktIZIWLaKnNeJ1SgBnVYhFPkQ4GMziBDK9ZP7a
	 sl+ui3bsw9wkgZWqf9zZOTGhQAs7TAK8DiXU5MgvtVzburFSl93VrIJXQB4IKiEfApg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YolWNNfr;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D85A606A31F;
	Wed, 30 Dec 2026 10:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D85A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YolWNNfr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=iFq9ntNgisGue3HFV+N63t9+V9zRnZl6GNvRd9owcBA=;
	b=YolWNNfr72mOmi1NAnr4m2fZymg9oVi3kN8d8YPkv10T3bZOmrBb+ssujQWuGj
	WmbYiyBAs7DSsHHtnUlajORoHOW3ERqDDHNHpKcorDXG/Gl5zMNNMNo8dO0OvAC0
	lgp0QvnHK8GkUJ03U9Bx3iqANU2aw4NkL5rSZVoyP2Fyw=
Received: from NUCI9.lan (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3v7aO2zRrNHkWOw--.38851S2;
	Wed, 30 Dec 2026 18:23:11 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com, i@seaslug.moe,
 gregkh@linuxfoundation.org, linux-arm-msm@vger.kernel.org,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v3 0/6] input: Novatek NT36523 SPI touch and Y700
 input support (RFC)
Date: Wed, 30 Dec 2026 18:23:10 +0800
Message-ID: <179862619044.18252.14290742692752625399@163.com>
In-Reply-To: <179861768606.17124.13496759685606759675@163.com>
References: <179861768606.17124.13496759685606759675@163.com>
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
X-CM-TRANSID:QCgvCgC3v7aO2zRrNHkWOw--.38851S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUe3kuDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w8CBms02481jwAA3R

Hi all,

I am withdrawing this v3 series from upstream review. It contains only
follow-up changes and depends on the unmerged Novatek NT36523 base driver
authored by Jiekai He (ShioUmiusi), who will handle the upstream submission
of that base work himself. I will not submit, re-author, or take over those
base patches.

I will hold these follow-ups and rework and validate them against the
appropriate upstream baseline once the base driver is available. Sorry for
the noise.

Thanks,
River Zhou

