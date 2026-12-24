Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798143153;
	b=THG1CGDaTL867UQWjZ7fGG2t5Jhw+Ho+OR8Fo6ogEcdN/AzxRoJ5IsKtWLcRaRcGGqmE
	 PA55JOhCX2BiubyyD+vdROxIvFGye1FLsEJf/gJuSQxxLz06bVplRTnQ7UtzrHQXleAaz
	 OI3GhaaQbMa8afVwxUR1U9kvM5MbjJRLg5/UtYBMQ1xSfJvHIwrdsCX6MgZxk8aORhVsU
	 FkLE3FLJmjUCxOCIBd4Bsbk/EHwZ0WJGEfIEtUoZAUrc6wGXMPCG6tcjrpq1q2dMv8/py
	 R9UkebJ953daE2XSQdMD6axw4OBqdKCqEE9fwkx8jgqg21MQKHDpyRUlddB7KX3Y/Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143153;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=P7gt+DsL6uX5EbtTsQ11inWqBrfcsGM2uZ9SMG2p3oU=;
	b=MUYXtnnIKlp8lyQOKPZvSHNbny6KfW+43xQwDPiNzaTyV6/JowwTm1jeL5x66+mN1ux7
	 mZ7s8skKGMsXWAbmaKSPD3OTHkHGbCIDHwRGS8plkFMoBOwo3Q6v5+X6SU70ktePi+LR6
	 aIHLJOPbGFFVHBDj8TH3G8S1BovBedZXD1udPSAyT/MeLiCO9Tq2otrJohG0tbTzB+e6H
	 XPNvj0pgCcYSkxMoxS4xyuYCGps6UXSpgKzrP8MNhC0HHpc/xKIwfd8KBL4iJO3UptrLE
	 JNoyG/d4HRKH+HzlHwc7I1oyrqEF4eFnzaqRy15IVcvfJMTj6VA7Te8D3+IF1QL8Hyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PHkw3jGv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.50
Received: from sender5-of-o50.zoho.com (sender5-of-o50.zoho.com [165.173.182.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD48606A31A;
	Thu, 24 Dec 2026 20:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PHkw3jGv
ARC-Seal: i=1; a=rsa-sha256; t=1798143141; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=cXbcQXPBmGSm5uJzJl5vI8GastYY5tWGtQZ1w/jzUkazUNHD6YZQc9fO9CNXsjjjWWYsz62ZG+ohyABlefu+Xb3Rzrdt2J8xNjeUv63FwbYfaHHWI2q5RE4lsh++Jx5UDdV4dxUaJyEvBNgYCgJukGHP6BbWWAUChXJ59yPVymQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798143141; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=P7gt+DsL6uX5EbtTsQ11inWqBrfcsGM2uZ9SMG2p3oU=; 
	b=LTS5sAy3KhgjHM8nVPVVsYEEsjdTUnvOx201c68L2l0Oxy/O1skIXI38mAWyyYXGwLAb1KMUH1MdhdArMzB59D1VKf+e1ZaWzWq766PdWZViz2+SbIFYyUjYkyogWuawxlZzomYFep7DE153zmbgxzxLmiVDqRqIDyPgpTwgDMc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=PHkw3jGvcZUwcBT/nzSPqZxjw6S3CPcCdITerTkKh6ewNpZUQTrIgHhvYqGzmE702jtOHKbYoujnnhbaSGU5lTFTIQ5JzwvHXfBcsJvitYJyKKQkYdbE/IGMsopzz449kwYIKYYS2a6gMihujeta6xiiKTb4ux2BdajLbIFW1Sk=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=P7gt+DsL6uX5EbtTsQ11inWqBrfcsGM2uZ9SMG2p3oU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798143138491337.8615512345625;
	Thu, 24 Dec 2026 12:12:18 -0800 (PST)
Date: Thu, 24 Dec 2026 12:12:16 -0800
From: Brian Mak <brian@bmak.me>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Sofia Schneider <sofia@schn.dev>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Miffe <miffe@miffe.org>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] HID: hp: Add support for HyperX Cloud Alpha
 Wireless
Message-ID: <ay14zJFoSud56Tpv@bmak.me>
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-5-brian@bmak.me>
 <ay1Hby9B7oKRJ7JH@pc>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ay1Hby9B7oKRJ7JH@pc>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.138.61
X-ZohoMailClient: External

On Thu, Dec 24, 2026 at 06:25:19PM +0200, Stefan Ghetu wrote:
> On Wed, Dec 23, 2026 at 07:34:18PM -0800, Brian Mak wrote:
> > The HyperX Cloud Alpha Wireless (03f0:098d) currently binds to
> > hid-generic, so its battery level and charging status are not available
> > through the power supply class.
> 
> Hi Brian,
> 
> I folded patch 2 into my v2 [1], with your Co-developed-by and
> Signed-off-by, so you can drop it. Patches 1, 3 and 4 apply on top.

Thanks! I'll let the maintainers drop patch 2 on their own, unless they
explicitly want a v3 to drop that.

> There is also an earlier patch from Miffe for the same headset, in
> hid-hyperx [2]. Only one driver should claim 03f0:098d, so it would be
> good to agree on where it goes. I think hid-hp fits better, since your
> patch 3 already describes the protocol in a table.

hid-hyperx appears to only contain mic mute button support for the
HyperX QuadCast 2 microphone, and Miffe's patch adds battery support on
top of that. I agree that this driver is probably a better place to add
it, since it already has battery support for another headset.

I wonder if these drivers should be renamed, so that hid-hyperx is for
mics, and hid-hp is for headsets. Maybe something like hid-hyperx-mic
and hid-hyperx-headset.

Also, IMO, the HW mic mute button should be independent of the OS's mic
mute status. So, I'm not sure why hid-hyperx would be used in the first
place.

> I ran patches 1, 3 and 4 on top of my v2 with emulated headsets (uhid).
> The Cloud III Wireless behaves as before, and connect, charging, level
> and disconnect work for the Cloud Alpha Wireless.

Just to be clear, you did not test the Cloud III Wireless on a real
headset? At the very least, I would like patch 1 tested on a real Cloud
III Wireless, just to make sure the HW doesn't behave weirdly when
switching the order of the commands.

Beyond that, emulated testing is fine, since I don't expect the Cloud
III Wireless' behavior to change otherwise.

Thanks,
Brian

> Thanks,
> Stefan
> 
> [1] https://lore.kernel.org/all/20261224161627.2452003-1-stefan.ghetu@nxp.com/
> [2] https://lore.kernel.org/all/20261125012602.177917-1-miffe@miffe.org/


