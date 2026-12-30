Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617375;
	b=qM6X7fqXG7x366NSgiSCr+S2blBAzC358yeSu2JzSFWfHgkhqoqOxSGOXoS9nSRWaF8Y
	 uTfKa5Q65OpPjGuorvQ4mdu8+yLce19W52RF9w/Y0GcD+BC1cjQCLYWL9MWATYtxo3yNV
	 XMW6th9n863G9YLiFGUITWWsYMANYqUfrY9ZpHTjSBxGmPmCrFKowMKVYr3WTAd2ahpp8
	 T4KcUAXy49rRmaKcuoUL5nSN1Ols870FweoMooFckVzJ3RsZ46mf1V+bD7WtEc3E6I7Bp
	 d/i0Gwkm3/bWHVyQzk1DEHpVinq34VgReZTze+x/TvsaZw02/vETJPVfmohe+dY03Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617375;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=grGc/s7+gaDjRega26RcTANmj4BmUGQscFNca+Ice2Y=;
	b=wlFLIOD5kaujqoFBjx8s2+a/RBSytcv+AX9AdrrvZE9WATymAy//0Hx4+mbl8kGdwd3T
	 lVxAAReb9v/XHlXHzyOz2Wf3WRYVXRDyMcDIEjE+mnCCdxhUnvS5ftY0fImvBMBVuGZkc
	 EpKRJ1ovQFRpCZDFBwcSpWHzWwzkgsCOkO/BafGWtOmf/MDE1FJfbAxMoiUGyGvTMb1Y7
	 g9AVCqSxroU9CgERudR0+no6XFfEx9rzKJlmQ0sJviT4XV0AZP7u2/dUgbrvoAKL/dV/Q
	 0ZRENtXyYAz3GPp0JbxRc5kNVH+w+GeErtV0RWnl8KqJzrYjHYlKqrvrs59jl+wt5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SygVlaIl;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB6E606A31F;
	Wed, 30 Dec 2026 07:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SygVlaIl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=grGc/s7+gaDjRega26RcTANmj4BmUGQscFNca+Ice2Y=;
	b=SygVlaIlWSAR/iwDJj8rnsjj/yNDCq0/Zc8Pk/9As0cLPb1sYjgAYpQbWKvyyt
	6mV7w7aRawgPVWKmXhaeXRilwhhS7uIQGFsbdRBp/9dtvxjrwV6cn3tpKJcr+23o
	ngVzCtRgkp5k/EjhVat/AsD0ZT9H1wzI35d8k2zJTpeh0=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wA3rqH0uDRr+f8qSA--.35989S2;
	Wed, 30 Dec 2026 15:55:32 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: dmitry.torokhov@gmail.com, hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
 sakari.ailus@linux.intel.com, i@seaslug.moe, gregkh@linuxfoundation.org,
 linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/9] input: touchscreen: nt36523: always re-upload
 firmware on
Date: Wed, 30 Dec 2026 15:55:32 +0800
Message-ID: <179861733220.7828.10580855131663447101@163.com>
In-Reply-To: <rwqgsq2zyqtnk3ij5hkvjaguvdbsw3vbhdkuc4g77fum7setiq@puvsz4m4ic7p>
References: <river-v2-07-input-cover-20261228@163.com>
 <20261228162012.6506-1-riverzhou2000@163.com>
 <rwqgsq2zyqtnk3ij5hkvjaguvdbsw3vbhdkuc4g77fum7setiq@puvsz4m4ic7p>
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
X-CM-TRANSID:_____wA3rqH0uDRr+f8qSA--.35989S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUOfOzDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BRTV2s0uPQeKAAA3Z

Hi Dmitry,

Thanks for the reminder. I'll add commit messages to all patches in the input
RFC series and resend. Sorry for omitting them.

River

