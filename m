Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071563;
	b=I9FkGqxJpXrTGnWca4kIiaUZ9u6zQgY1XKC6hAjfltP1l0FhW7LcrrKIrqvZ4UF0EBfU
	 Ls5P0BORKkC9BGOXn4LKan0jhy3FXO+snFJdEBlf/pGnEsbje7EAWM4x30cheIljE2S2W
	 nEirYUcXRLqUGn+EXtHygq46HvFR7exgJMzQv6Q3dw1BdDTl1Y4nAg11qVqfADxHYpTVk
	 DFpxpmmRej2TIk4fgI8//LguC774ri+oD2IXurh69Zrl8PoO9E1tgtzhseFFbbM7ChPwr
	 UZ9rOrtkV/c01DFIPbIieh1vlcQjhDxmCvfjtlUINyqSud0hgyY6S04eL/pzTFK9uJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gu24I9Q+i+oMgbQrIcaticFbqjafgVAr7A071lLrJxs=;
	b=OiFey9maG3NoLYUDpTsz9PkC6G7PE+Egt0AR5nCvMWYozry1Xv9DWCsDOu/rVRM3kJfJ
	 iTkReIU2JxLbCqhBkl9WJQ7T/TDpo+pCwMZt3QdhzvvuS029fxXZQXM63xJaXfFqfsdRG
	 EUqVxFeMoh68qKe1tiE5hxhp7xoAFt1W7Ptuexjx0vEF4KFRrNRWeAe8/EG4DrnRWhdjw
	 L260jTsMy6ww2JmLvmLEWOWaNeA1evPXdjqYxXdJRrb+aZtrpE2G/F/qgZVOCifwZ36uj
	 GOj70ub2ToPlbTP83+mv5xedHPd5yvMdpMALK8JAwJsOd0QYX73LHcc2UJh5mI3peGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHOmTLs1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F88F606A31A;
	Sat, 12 Dec 2026 10:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHOmTLs1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E362C1F00936;
	Sat, 12 Dec 2026 10:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071563;
	bh=gu24I9Q+i+oMgbQrIcaticFbqjafgVAr7A071lLrJxs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QHOmTLs12gzjy1hHZOuXd8hlut20LX9TsQAXYBe6zsjuOsAtgem5ikPdReh4xe9as
	 oWXYwy4p+TBP9vKrSeSwYNEhcpY2HLUomYEEswvYEFQagSeYmOdcrozT4i+1dIHB+n
	 3M5myFfiP4eWdtD5P3NyLr44yCHQQiRo0f0K3PxE3U7gqz8oiKqf3ubE3YGKUsNCSK
	 qRrWseRs9bHH9lsH6ZmXz2+GiQL5RwoGjM12OrZIBxa/13Lh94K4GjtSaLlZFN4v2R
	 b7Qpa4Zo07H+6cN0npkebADkmXJC29k59Kdqc6MGKv/73w9CelprqBDtVdlbtK0bpa
	 kEc4kXXpjOygg==
Message-ID: <sashiko-outbox-265378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/30] ALSA: msnd-classic: remove gameport support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, linux-input@vger.kernel.org, linux-sound@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261212100235.42454-20-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
 <20261212100235.42454-20-enelsonmoore@gmail.com>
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
Date: Sat, 12 Dec 2026 10:32:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: msnd: commit message misattributes removal to msnd-classic
--

commit 25ab936926510a88a670cb91f1070aa3b8d74e1a
Author: Ethan Nelson-Moore <enelsonmoore@gmail.com>

> ALSA: msnd-classic: remove gameport support
>
> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.
>
> As part of removing gameport support entirely from the kernel, remove
> it from the msnd-classic sound driver. (The msnd-classic driver uses
> the same source file as msnd-pinnacle, with a macro used to
> differentiate them.)
>
> Also remove a stale reference to manual configuration of the Linux
> MPU-401 driver, which is no longer necessary.
>
> Code related to gameport configuration remains inside the shell archive
> Documentation/sound/cards/multisound.sh because removing it would
> require regenerating the archive, and that is not worth the effort for
> such old hardware.
>
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

[Severity: Low]
Should the subject and commit message refer to msnd-pinnacle rather than
msnd-classic?

msnd_classic.c defines MSND_CLASSIC before including msnd_pinnacle.c.
Every removed joystick_io hunk in msnd_pinnacle.c (the array,
module_param_hw_array(), and the setup in snd_msnd_isa_probe()) was only
compiled when MSND_CLASSIC was undefined.

The updated documentation in Documentation/sound/cards/multisound.sh
also applies to Pinnacle/Fiji hardware, leaving snd-msnd-classic
unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212100235.4245=
4-1-enelsonmoore@gmail.com?part=3D19
