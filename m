Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795913415;
	b=fbt+lKrFthmhT9tNck/Xxgr2HHkCJd/RqhTqDxvuGmdWDkEDlKZnt9DLTwbLGl+8cSRw
	 9OSNvkiWyGP2c90KIWY1n/U8qr/nV3TyoDUjuzkLN2h6bTVBaV+RDl7JVUTWVfw687ayD
	 ab1z3/qITMjhhpgezb86giLRuY5PpPOdAZvbe3+gnvVUVFjXY+h7bUPIYWQfcoTM4GAWm
	 AF7pu7NdwMH4Ylm0CCGMolEw0lKCKDDBvYXiiCBKHzTBHYy1E7sYxYemA8o0sbSjLWeJk
	 HuXp697GHYRpIROENqU9G3W5bawk5vUGKoMadCCYq40VwnGBvwX+c9cozvbqarGisew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795913415;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SJUiIiIIzyS8rdkl+ioEYj1I3WEakK9t42/uK3fP7ZA=;
	b=yy+NaQPuZA8IULLc4PNUmwREoS+UIzpDXA2mzk2LOkA4ntF6OEOfLaU+LqcKdtYhA6pG
	 Qd3U7+255KgvNxVyVbPAR/AtIacjVcICJi4nDrKxnofxyXop6gNeeUWUyJ1s5ctH3mQ+J
	 BLZDYQ78E9JiF6n/1aJam2aw0Ged4hhPMTzS42bcmVPRhCtiXojlhekElGcNKxQm7QOkF
	 5+bduankJUVwFujXEcuJbmAlqLQgCXn7+123JRg5FfKc1WEn2hT4lh80TwSeD8f6InTc/
	 uNl8anO+XmxSfQDTlgLflQtFOVfvufZ5sQhZBXWNvoVQhsa7KcmyNMNf4HHdJ0XGcwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhQJX3Ok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78ED606A31C;
	Sun, 29 Nov 2026 00:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhQJX3Ok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0D6E1F00896;
	Sun, 29 Nov 2026 00:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795913415;
	bh=SJUiIiIIzyS8rdkl+ioEYj1I3WEakK9t42/uK3fP7ZA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PhQJX3OkCATJ2KKZAj4LzkH6NLrPSX82MVFs6KIwUO5QRvuFbPKJDABfojMiX6XVu
	 hOXvcmF3+LuQKei8ihLQ+hweyY5TMQmDCFSVlBiashb1MKTDLrHK5ZIQiKEpBrg59x
	 mi81zvA+pCFzbJunnRb/9kNvcJjPW6Uqi8husiVbH9IX2RVR9qphZcVyDa6E7iQb8h
	 N+XiQs0aQgMl4iaUgtSwZA+EVCTIC0T53tPoZ9TG0Z4qeuCuJLI133YiP+FdFHWUIW
	 JJG5V/5TpcnD/un+pnlDJkjtJ4sQf/I51hk5r+JgugE2+8w8rwnWPficigGCeLnV9M
	 R7xbqZ0+agdlg==
Date: Sun, 29 Nov 2026 00:50:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Fabio Estevam <festevam@gmail.com>
Cc: lee@kernel.org, maz@kernel.org, andy@kernel.org,
 dmitry.torokhov@gmail.com, linux-input@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, crofts@kernel.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev, Krzysztof Kozlowski
 <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 1/4] dt-bindings: mfd: mxs-lradc: Fix interrupt order
Message-ID: <20261129005010.6379977d@jic23-hlaptop>
In-Reply-To: <CAOMZO5Dp6KYkd6=hsK366x_83ji9tdumq9k5tWXJGvW0EeRpDg@mail.gmail.com>
References: <20261119134041.16611-1-festevam@gmail.com>
	<20261121231726.71aa1aba@jic23-hlaptop>
	<CAOMZO5Dp6KYkd6=hsK366x_83ji9tdumq9k5tWXJGvW0EeRpDg@mail.gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
Content-Transfer-Encoding: quoted-printable

On Sun, 22 Nov 2026 08:30:41 -0300
Fabio Estevam <festevam@gmail.com> wrote:

> Hi Jonathan,
>=20
> On Sat, Nov 21, 2026 at 8:17=E2=80=AFPM Jonathan Cameron <jic23@kernel.or=
g> wrote:
>=20
> > This bit belongs below the --- with the change log.
> > I'll fix up if you don't have to do a v6 for other reasons. =20
>=20
> Please fix it up. For now, I don't plan to do a v6.
I'm assuming there will be a v6 given other feedback.
>=20
> Thanks

