Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071964;
	b=nt4tVwXdhkH+vWe93slM7xi09FSnvztK3g6339E2+R1l5WDzQtIRCuDwsEBM87JsC6wX
	 ZHzGOfDJEZqvOgRQJEVaX2bkdl5XVkfgmDELXi9dVxJoxqA6xTk0RnAEMyIbuRnpkLhVw
	 b+d/lp84j3OXNWMo6+wbWWlVXpbS23nTkgj/JdhfU/4f6anoOeHIqjDX07Ac+4aXhNXqO
	 ywdkRObtD9PUqEfNN/52zfBsMOmgGQit4N2TCO2OYhXy3q4CvSuldd7WbgvSJHJ5NwCwW
	 2wUvbm4DpvAiFd8/bBaE08zsX69tuyvuB5pe81VUJpu0RNtSVcLy0JUN3onTLLiuZ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S4t9/N/GG00Vc72F4vUbyvPgtQ4f+ipBBsGb/6oCTDQ=;
	b=gVmmCTl6q8zsJ1VhfXDv1CIFoXBkP9k3g/Cgi4/hQUhX3drUvw8lsJMi/pQV0T6uO1qj
	 nX+tn7O1hP+NULdM2n7l63kXxLhntz+OSuc/7dR0PcemJPm8poidN8PoRgB6SoOHKzcfK
	 sLt3AwSqHKBXXZSlzMGNMgduMZZgQ2r6VQv3FP/oyvKf1BVFAVuwhiWAaTLqrbPrWvoyr
	 2pwiu0yXXC41I1XxCi4l8rKl0E4JPdOdJ8RPa5gUZFR4zBYwtaLWN9gi+COPjzhXCyP5z
	 7+ZmalxWXOvhy8CSklrHfqetuEgr+J3ZdMS1ysa8X4FHSKT0NFp8x9N0zVstZXU1nKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9IiSV3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B892B606A32E;
	Sat, 12 Dec 2026 10:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9IiSV3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23E691F01567;
	Sat, 12 Dec 2026 10:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071964;
	bh=S4t9/N/GG00Vc72F4vUbyvPgtQ4f+ipBBsGb/6oCTDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E9IiSV3eaFrt7YZRAJ0Fwcl4Y0c6c527Yo9XH0+N2BUw0CaRFqzz7yFqZV3GsrFtH
	 N51ycFNaEVOwlBDBEsX38NrpfilBIh4eEkYbCAztdo8nFqN6iJCO/WYECZhnr6+tQ3
	 7eFJxesihUjlB4X1Bp2d9+PVIWr9103TbGQE809rRv9IUriieTAxTwj/UDZdMeB1Rj
	 Vtb2dDzg/M6C0MkOhTe/fXJMaC0ygY7JCRHSqSBERLIGjFEM4X5OrcsmNd+0ydn0cE
	 Cs03fG3VqaSnN69m8ouAAUFfWV6QUudfNbRWnU9Bf8cp4KA2EGZ5tQOYZW9CJHczGt
	 HTKcI6QZlKx/Q==
Message-ID: <sashiko-outbox-265414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/30] ALSA: emu10k1: remove gameport support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, linux-input@vger.kernel.org, linux-sound@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261212100235.42454-11-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
 <20261212100235.42454-11-enelsonmoore@gmail.com>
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
Date: Sat, 12 Dec 2026 10:39:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: emu10k1: snd_emu10k1_init() clears Audigy
  HCFG_PHASE_TRACK_MASK bit
- [Low] ALSA: emu10k1: undisclosed emu10k1-gp removal drops
  ca0106/emu10k1x support
--

commit 67987d07074d3c0a425a7d7a1ed23b2bd0568539
Author: Ethan Nelson-Moore <enelsonmoore@gmail.com>

ALSA: emu10k1: remove gameport support

This commit removes the standalone emu10k1-gp gameport driver along with
its Kconfig, Makefile, and defconfig entries, and stops setting
HCFG_JOYENABLE in snd_emu10k1_init().

[ ... ]

> diff --git a/drivers/input/gameport/emu10k1-gp.c b/drivers/input/gameport=
/emu10k1-gp.c
> deleted file mode 100644
> index ee97621df59dd..0000000000000
> --- a/drivers/input/gameport/emu10k1-gp.c
> +++ /dev/null

[ ... ]

> -static const struct pci_device_id emu_tbl[] =3D {
> -
> -	{ 0x1102, 0x7002, PCI_ANY_ID, PCI_ANY_ID }, /* SB Live gameport */
> -	{ 0x1102, 0x7003, PCI_ANY_ID, PCI_ANY_ID }, /* Audigy gameport */
> -	{ 0x1102, 0x7004, PCI_ANY_ID, PCI_ANY_ID }, /* Dell SB Live */
> -	{ 0x1102, 0x7005, PCI_ANY_ID, PCI_ANY_ID }, /* Audigy LS gameport */
> -	{ 0, }
> -};

[Severity: Low]
Should deleting drivers/input/gameport/emu10k1-gp.c be split into a
separate Input commit, or at least disclosed in the commit message?

The subject and commit message only mention removing gameport support
from the emu10k1 sound driver, but emu10k1-gp also binds to the
gameports on Dell SB Live (audio driven by snd-emu10k1x) and Audigy LS
(audio driven by snd-ca0106).

Because emu10k1-gp is an independent Input PCI driver with no build
dependency on sound/pci/emu10k1/, removing it here silently drops
support for those cards and couples unrelated ALSA and Input changes.

[ ... ]

> diff --git a/sound/pci/emu10k1/emu10k1_main.c b/sound/pci/emu10k1/emu10k1=
_main.c
> index b2fe2d164ba88..5c05ec16ffb14 100644
> --- a/sound/pci/emu10k1/emu10k1_main.c
> +++ b/sound/pci/emu10k1/emu10k1_main.c
> @@ -284,18 +284,12 @@ static int snd_emu10k1_init(struct snd_emu10k1 *emu=
, int enable_ir)
>  			outl(HCFG_AUDIOENABLE |
>  			     HCFG_AC3ENABLE_CDSPDIF |
>  			     HCFG_AC3ENABLE_GPSPDIF |
> -			     HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
> +			     HCFG_AUTOMUTE, emu->port + HCFG);
>  		else
> -			outl(HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
> -	/* FIXME: Remove all these emu->model and replace it with a card recogn=
ition parameter,
> -	 * e.g. card_capabilities->joystick */
> -	} else if (emu->model =3D=3D 0x20 ||
> -	    emu->model =3D=3D 0xc400 ||
> -	    (emu->model =3D=3D 0x21 && emu->revision < 6))
> +			outl(HCFG_AUTOMUTE, emu->port + HCFG);
> +	} else {
>  		outl(HCFG_LOCKTANKCACHE_MASK | HCFG_AUTOMUTE, emu->port + HCFG);
> -	else
> -		/* With on-chip joystick */
> -		outl(HCFG_LOCKTANKCACHE_MASK | HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->po=
rt + HCFG);
> +	}

[Severity: Medium]
Does removing HCFG_JOYENABLE from the emu->audigy branches clear bit 9
of HCFG_PHASE_TRACK_MASK on CA0102, CA0108, and CA0109 cards?

In include/sound/emu10k1.h, HCFG_JOYENABLE is only defined for older
EMU10K1 chips, while the same bit (0x00000200) falls inside
HCFG_PHASE_TRACK_MASK on Alice2/CA0102:

include/sound/emu10k1.h:
/* Specific to Alice2, CA0102 */
...
#define HCFG_PHASE_TRACK_MASK	0x00000700	/* When set, forces corresponding =
input to	*/
						/* phase track the previous input.		*/
						/* I2S0 can phase track the last S/PDIF input	*/
...
/* Older chips */
...
#define HCFG_JOYENABLE      	0x00000200	/* Internal joystick enable    			*/

snd_emu10k1_create() sets emu->audigy for all emu10k2_chip devices, and
snd_emu10k1_init() runs on every probe and resume.  Dropping 0x00000200
from both emu->audigy writes clears a phase-tracking bit instead of a
joystick enable bit, risking digital/I2S capture sync regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212100235.4245=
4-1-enelsonmoore@gmail.com?part=3D10
