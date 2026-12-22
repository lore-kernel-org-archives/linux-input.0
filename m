Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941573;
	b=m3KtcAW/hnv8uSRsQsOkpUgz2y2iPU294PfhWLV7MUAH04wJ/Y9BWlw4hu0c35lfnhJQ
	 /ldHZOsLkXRnsCSIwuyRbTN0Vrk2uv3RuGqlkyPBONWvHRmex92jOVISWwYf7vqaFK3gJ
	 vcv9/r5otkpvqdfyvV+JfDDBiWFg1oGL7kN3LhCuNPXpL7HMhjdcTaq0oUvy5JIgBdlJx
	 csI+WnizKoaIBPMdKte0yVhYvBmP0H7B3svky4x2Pk2C2eIkE6MwOB7qkRRE4a2BSMsrJ
	 dXy1K1N6Qoif9upgcbPdcjOU+U0G/Ovvu5Nwex/WlriHNhY8Z8C7EQQNSofM4+BqrPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nBq4EZ8GL0qYD0fk0WQDoobj06ct/ZgtvD+q1bfWzgo=;
	b=HBszj/cGv6XMXnmdAXcXfOa8QK15gJaAfwq2oR4o+umeT8sPqXnL4FqwfBVMsFe1vWW5
	 PPai/uuzm9BDaYxQkOqgJiBA5q6vW+SCyR2SloiLYbJvvpsqTvwwOjlw03EjmStVjcgZ/
	 hAUSUwyyUtHpCxbcuVHqDimCHmso4j3yncwxx7ofNSX0j9xUbUksr/SuK9XVYsRFPL4GS
	 lcMQ+w5H8YtvwdQcdYdTBrSZJOUMyZA/+fM88hmbr7sn5XH9mraWD6SeO25sGddQQ5qLe
	 vk7jF6gHyLQl446P8vpGRHUXtTxpdf80bSctCs2TJzBvi7oW2YXy5kJ5vk01o+JwU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELACChT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801C9606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 12:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELACChT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DF61F000D9;
	Tue, 22 Dec 2026 12:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941573;
	bh=nBq4EZ8GL0qYD0fk0WQDoobj06ct/ZgtvD+q1bfWzgo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ELACChT5SOQNQ1XOU8Ta/qY4QB73ZPrkxCvuSxwPmYtLcAc/gSExooMoZoi1ucpLj
	 KEM6N5D4uiprGBZjYCTjT/aVubK+Cd+adp2iq2czrW0P/KGJyQdNdPAJXde+bX5n2B
	 fSsKaUBuzjWBCTgA7g+JhTLFe+g4UDvdSxE1knFsJjthdwmXkRHn/hPmPCniddiNqq
	 upc7LKeLEBGlcqoqFyBWUEDECzwcl47koI16GEAaylbP7462R7xyLFCTjZ04mcIk35
	 KDpg+zM6OuF6dUk7fZ3WLEt2vSraMjCI+znGCabWT6y2rmq616sRxq/RohaBJDlrcC
	 TNiq2hs0oLNog==
Message-ID: <sashiko-outbox-284244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] HID: amd_sfh: Add interrupt quirk for HP ENVY x360
 13-ay0xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFudGFzIE1pc2nFq25hcw==?= <mantas.misiunas1212@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222120712.39442-3-mantas.misiunas1212@gmail.com>
References: <20261222120712.39442-1-mantas.misiunas1212@gmail.com>
 <20261222120712.39442-3-mantas.misiunas1212@gmail.com>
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
Date: Tue, 22 Dec 2026 12:12:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: amd_sfh: missing Fixes trailer for commit b300667b33b2
--

commit 0315a0cbb1b042ff26af30598180ec902aaea273
Author: Mantas Misi=C5=ABnas <mantas.misiunas1212@gmail.com>

> HID: amd_sfh: Add interrupt quirk for HP ENVY x360 13-ay0xxx
>
> On the HP ENVY x360 Convertible 13-ay0xxx (Ryzen 7 4700U) no sensor is
> usable, because the driver gives up during probe:
>
>   pcie_mp2_amd 0000:04:00.7: Failed to discover, sensors not enabled is 0
>
> As on the other machines in dmi_sfh_table, the hub does not report the
> sensors as enabled while the interrupt disable bit is set in the command.
> Add the machine to the table.
>
> With this and the sensor mask override for the same machine, the
> accelerometer reports live data and the screen rotates in all four
> orientations.
>
> The change was written with the help of an AI coding assistant (Claude
> Code, Claude Opus 5.6), and tested on the affected hardware by the
> submitter.
>
> Signed-off-by: Mantas Misi=C5=ABnas <mantas.misiunas1212@gmail.com>

[Severity: Low]
This fixes a sensor-enable regression caused by setting the interrupt
disable bit on MP2 v2 sensor commands.  Should this include:

  Fixes: b300667b33b2 ("HID: amd_sfh: Disable the interrupt for all command=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222120712.3944=
2-1-mantas.misiunas1212@gmail.com?part=3D2
