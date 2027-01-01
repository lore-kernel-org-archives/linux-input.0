Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829036;
	b=u64NalfEsbtVOQ6wDZLi8y0c8OHG6hXfHYlZa3FazWaFSiNo5WSNODKLLpC+ZpCl8U0p
	 6oHyHhAM0l6//Gk6x2aqG573hxUmhTGxYPOoxs07xg4CmoEbOcGy/u+JVFP8hdDm9haL5
	 dOgUz1xgtXLpkCvDFHsqvmGxxIVdI/FQzGtUCp5+wEvkG4L9aKxN2tJ4CJBYYQh5B/bw/
	 bdzo6WSelZfd+OW+fIfPPmxbNmRNFsZ9n9MU7HOL7599jv7aVmtb7FKgAmqOG6nQbCP1A
	 gUvWzBo++zvYqAskvgq/jHgzZ71umhO9af0hUipaINj7+r4F/K2FuqThUqfGCDo286Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4j0OJAuUttEEiz4lhPH6UcMP5ATrir2RWAEPt5xNhyE=;
	b=j9AYKM34PTNOnTPBCV3AL/AvwgMG7F0TxOrXZI1iSFQZSc82QBZvGuqqnGi+Rc3ZvzmB
	 YlSF/lIERVqe9J56NwaRbH/teuWEPifBr4TcLFPfpPGxATJ0ZBOVv2smatz+qMDDr2CVG
	 2+K569RfR8Mo8hvwAMC1zU+0Sq02bBQgW4fc1iq/Vneqhz18R10k+f1NWh7YY7UqGBg8b
	 vV0mcXP6emZtY1fNZU25ZEFZqJRKbRYsZuZQbU3iuyEuOvtz0yQ6Z5zd7WU6qo1GcQFaa
	 7zfHdu2rA8aoyBxI2S8UnOs5uOFhDnbKv/Fys8xY+wWrxeOMJzZvDgsRY9f4IL8ng+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZBOrFGz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E7660A2612
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 18:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZBOrFGz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03221F000C4;
	Fri,  1 Jan 2027 18:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829036;
	bh=4j0OJAuUttEEiz4lhPH6UcMP5ATrir2RWAEPt5xNhyE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oZBOrFGzhjtDPtiSFsl3VW06JHFtZMCnktgXZnrrvHSaPa2zXLucsv5bUj8apm3/B
	 PUOl7BXlAwGS3aCFKUw/JjbuebrSGZ28PbxiY1LtfGAJdo0WcTEvzMKuCLWD7azyd7
	 UACz0BzJgotUnuY2gGQ/RUrEZk8K0UOjexqyp8KK6Ty1o0AGhiX7rnQ/KYz4+fglfq
	 D1iFFFJrnEw0LnahqyYevIebswPR3wMnHd8onMDD9skWFeTrvtBKjYcOXN49RnffLy
	 HIIwlHpaC534aUBQG0MVGT88IwbdszTty5jOjKuPnbtDPFz0rXDTNaahrQ8fzcffUC
	 iE64UaqLsHP9Q==
Message-ID: <sashiko-outbox-294917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/5] HID: logitech-hidpp: round touchpad resolution
 to the nearest unit/mm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitriy Geels" <dmitriy.geels@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101183517.177324-2-dmitriy.geels@gmail.com>
References: <20270101183517.177324-1-dmitriy.geels@gmail.com>
 <20270101183517.177324-2-dmitriy.geels@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 18:43:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: logitech-hidpp: missing Fixes trailer for resolution
  conversion fix
--

commit ac7faa652ca5c3331c1d104ad15f92f00f4610b8
Author: Dmitriy Geels <dmitriy.geels@gmail.com>

> HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
>
> Use 25.4 mm per inch and round the result instead of truncating an
> approximation. For a touchpad reporting 252 dpi, this gives 10 units
> per mm instead of 9 and avoids overstating its physical dimensions.
>
> This is an AI-assisted patch.
>
> Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>

[Severity: Low]
This looks like a bug fix for the DPI-to-units/mm conversion in
hidpp_touchpad_get_raw_info().  Should this include:

  Fixes: 2f31c5252910 ("HID: Introduce hidpp, a module to handle Logitech h=
id++ devices")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101183517.1773=
24-1-dmitriy.geels@gmail.com?part=3D1
