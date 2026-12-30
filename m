Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622114;
	b=ROtQJDbajvwG0y2s1575SlZI/JbyYv71Y5cfCkSQlrsbabSHVisWtiuANsOf7sac6PHd
	 rSinWHkThDvl26g+kIlcHzL07qsBqKaHtmI+0B+rk6f1KEAd1Now5whwulKf7n8WWoZpJ
	 oEtdmlFE3Z+2TbXxtK7wN1py51cJpg1YTGYuSYTXRZ7w05u5zhq79NV/SvdavgFDjnrfI
	 /5wdB0m/Wpc60dSQuaG4uzEeiCP3l52DAH8cm1nZnul6Xqh81jtNhS0dnoDiijsJRNq+S
	 GVHOE6v6+UoI6iddP5rdhlvlyjVZ2VsU9y1rF77/8FQxwJmzKZ4bisMgNJWcPhRhUcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622114;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gjsP2JqeXa+BDWdcnBHofYU6YF/JmwgLnQgqw7miAzQ=;
	b=RD+1qxJVXORu2JBh+8DdwkwjbF5BzDndX9fLSzxBb7Gfre5q/iZj9/o9Dae3YqLZjgj+
	 x0iiv9v/VCvPMKl+0FFl3DwbGymnPIjNWxuYXUh2cXBPftaRBk5JCniCOsKEw8jfnkO/I
	 acmGbuqv7HRvqqf/YtqimWZQCavzzWnEogtHV6e6bqDrHNAobRpeSv6wzNctcxb1JQhlj
	 MnDi09++f06DEKxPGTxdMre4lMpueye5dkli/XpkqqU9Ub/WqntcxOz7z3z6OX9BYO9Xa
	 /rukHGfNscK0dyWVLkAFpvtTpECb1oRPlkXuFZF0Pi33SXM9Qe7kAEBKL1jdZ56Oesw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N6QKKWi6;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10D0606A699;
	Wed, 30 Dec 2026 09:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F10D0606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N6QKKWi6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=gjsP2JqeXa+BDWdcnBHofYU6YF/JmwgLnQgqw7miAzQ=;
	b=N6QKKWi6dk2jZVcDanTs35CXjp5/GeMR133Q0td1uW8ADGeUY9WWhBG20Od97k
	5UOqPY19DCfIrT6J1V4JiRGHCGe+8SbXJ9rNxBUnZMTKrtYMKFbva/Y3JxNjdOBf
	qgb/ez57PDrUzJXqosHYElRytyuCgO2Pv22ppC1cysjOE=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD314B6yzRr+v5kSQ--.62716S2;
	Wed, 30 Dec 2026 17:14:34 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: dmitry.torokhov@gmail.com, hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
 sakari.ailus@linux.intel.com, i@seaslug.moe, gregkh@linuxfoundation.org,
 linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/9] input: touchscreen: nt36523: always re-upload
 firmware on
Date: Wed, 30 Dec 2026 17:14:34 +0800
Message-ID: <179862207429.16328.6366827815932997054@163.com>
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
X-CM-TRANSID:_____wD314B6yzRr+v5kSQ--.62716S2
X-Coremail-Antispam: 1Uf129KBjvdXoW5Kr15CF1xAFy5uF4DXryrWFg_yoWxGFb_ur
	Wkur1xt34xCFsrCwn7KF4av3ySk3ykCr95tr48Wr429r1Y9rZYga15Grnxuw1IyrZY9Fyq
	krZ5twn29rWS9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRixwIJUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xv4-Gs0y3ufxQAA3B

Hi Dmitry,

Thanks again for the reminder. I added commit messages to all the
River-authored input patches and sent them as [RFC PATCH v3 0/6], cover
Message-ID <179861768606.17124.13496759685606759675@163.com>.

One remaining dependency: the v3 series currently contains only the
River-authored follow-ups; the base nt36523 driver/haptic/defer patches
are ShioUmiusi's/Jiekai's work and are not in current linux-next. I have
asked them about the base driver ownership and will not resend the
follow-ups as a standalone series until that is resolved. The
commit-message issue is fixed.

Thanks,
River

