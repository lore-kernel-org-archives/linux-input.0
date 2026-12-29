Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798565108;
	b=eryX8i4RtpxxP5ULl6XlTa6GmNz29NhKCSqeoiODdxtHZpYsSpX6ZNJFRZijzyMZKk2B
	 9mJcwy1I0R8nWNQ3eyUO0iAtR49RwmN8IHHpu/Zv1F/CYLGbehDkcgQbgtsOwrbImB3h6
	 zygd424gjejFqTuPkNfsK11r9zopC+IY5l0+TulApctCjRSTlCp6hSCXKOiV7az0mECy1
	 L4jCSS3InMyi08ygMFQp6kwX43KMxSCRKRAZqfW/Q8JOCiSZjGZq9pI4FGAYlYFDafpD7
	 ufrEeZmkA1L71t7Fur1xCJLxpMbJDUZPksKhnTFwk6JzcI6Mkk7x5OFl45gz8IZ6Eww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565108;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=V1J5S1pwCupSEChVpMtupd2T97ukg1dyGFJtzzfsifQ=;
	b=aAecN3uh952ftzD2/JAbCLP5zIp+iSu4swzdxFmHXWYI0XtNaIhBuCDHTljA/9rI3ytB
	 kmGLrbN7lqrxWi4TWUQoN4znkdsTuLXaugJRyHtmZMwRWBL6FAjGPiuODAtBO6kCu1Wpr
	 5I0ZkBwQagjML5jr3XJpOZ1u63y5TFDNEhlYHfGl4p7X7yfNvCrrT/6pafCj47VKf41u7
	 ADGD7bpNlHAUzsDg0DAqaO1/7VUhN84lYJAcjckWNRe2zNZOmyJ1DkA04eOrnzqoB3Ps0
	 r2Huaaqxhx5URyBwSso1b1mHB+XlmhIUv5CRTl21sXelQm/kIO8sJe0AlXAiUIMvA9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Ian1m30y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA412606A31F;
	Tue, 29 Dec 2026 17:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA412606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Ian1m30y
ARC-Seal: i=1; a=rsa-sha256; t=1798565086; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=l9gmJABseCZHWKtEtkMvF/GJZJcczl1Av72+Z4okeDUKMe71h5XLF+NfZuxKtmp9qVeewYhKsYHcXUp6v7MXjgf+igURVjgQwhQp+ZgOI4/IrzeXFUrRIq3bYC7VKbub+7Nhi4GAqvaFRurnXpBeWe+uCHva/zq59XfuXVeXXRg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798565086; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=V1J5S1pwCupSEChVpMtupd2T97ukg1dyGFJtzzfsifQ=; 
	b=i6KA5YEPms/Phs3BlReQd/syvOnS+JXWOkO+jjqnfm7EsXzfJNsqoEjDDBbQ12BCw+hUBo6ltuIvZlL+RX+pkqabR2Q1UsEmzAjb4RJo5MmFQZGU4QlGeRjkLh++9eU813q/NBtHcNyDCGE1snIyXPUE7zNbWP1cEXisAflw91M=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Ian1m30yEOmfsf1QCgFgWxhGqw4qMZfrJVgpQg9pBi7Zm/KGtVbAH02BP8pMeRDFgdS6xRu0C2nvQ86wm9YEDt8E+YwtORLZeCbR4qvyNM3jw7/JOZAH1ElRNd3rqjr1S/v8bShsxmXJdBOdnqogvyJGikzOjkyyzRNNu8ZWxPGQ/anxoNmXdJ04NpkokjqZGRqAuJjZtI/oJjcXKCsKxN1cIvqjTZ3eVafk5e3GE9f/30ehmeAfwT3N2DHzQx2GnVi6SOfGRjAAmLbAEl+aLVrWM+HvmO7yZyHQ/iyN+O3oLa6RWFew4ScJt8IcYH10XxX/b34QhVVOuerZa1vIuA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=V1J5S1pwCupSEChVpMtupd2T97ukg1dyGFJtzzfsifQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798565083272283.5048925550798;
	Tue, 29 Dec 2026 09:24:43 -0800 (PST)
Message-ID: <65fa0d22f64e9e4bdc3de488403fa805b092a28a.camel@rong.moe>
Subject: Re: On the hid-lamparray design
From: Rong Zhang <i@rong.moe>
To: Cristian Mazzotta <cmmazzo@icloud.com>
Cc: aczubak@google.com, aer@tuxedocomputers.com, bentiss@kernel.org, 
	ciro.pedrini@gmail.com, dmitry.torokhov@gmail.com, jikos@kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 rydberg@bitmath.org
In-Reply-To: <20261229144831.8322-1-cmmazzo@icloud.com>
References: <f07a69ff209b6e1142dc0afad9db73bae3a3660f.camel@rong.moe>
	 <20261229144831.8322-1-cmmazzo@icloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 01:19:38 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Cristian,

On Tue, 2026-12-29 at 08:48 -0600, Cristian Mazzotta wrote:
> Hi Rong.
>=20
> I have pushed some new commits onto my GitHub
>=20
> Link here:
> https://github.com/BoiledEggs18/linux/commits/lamparray-review/

Thanks! The changes looks good to me.

>=20
> It's 11 small commits, so you can squash them however. They cover your
> comments on the scan order, idx, the struct layout, and having one
> snoop per LampArray device, plus some of the smaller Sashiko findings
> in hid-lamparray.c. I left the hidraw and hid-plugin ones to you.
>=20
> On the ENE controller, holding each zone, unbinding with both held, and
> sending out-of-range reports all work with nothing from KASAN or
> lockdep. The bitmap, leak, and wrong lamp fixes are only from review
> since I was unable to trigger them on my device.
>=20
> I have two more questions yet again:
>  - Should I use your new hid_get_feature_report() instead of my own
>    read function? I think it would cover most of your comments on the
>    raw request commit.

Yes. I think in this manner you can revert your changes around
lamparray_extract_field_entry() and use lamparray_extract_usage() as
before.

>  - For per-lamparray quirks, how should a quirk say which lamparray
>    device it's for?

Perhaps collection_idx?=C2=A0Note that the collection_idx field should be
`unsigned int'. UINT_MAX means all.

String-based quirks become

   BUS:VID:PID[:COLLECTION]:flag1|!flag2|flag3=3D789|...

>=20
> After that, I'd like to fix the autonomous mode bug by bringing back
> led_sysfs_disable() with a workqueue, if that sounds good to you.

Ack.

Thanks,
Rong

>=20
> Thanks,
> Cristian Mazzotta
