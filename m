Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520150;
	b=B9u79ofvwuyd+2SFRefcM8um3A4EmSVo9KW1h31kpK/2thUerQPPpxY5KBGYoCjOR9wN
	 Ly9OVlERwiO2b54LLowbhShRd63qkdvt2DX2FD2gH+5wj09ZNtzrlz2lRZ5D0JtrE3u0o
	 9k5s96fTBrt3ziyka99vISFLCOD/fAQiCAbywNesVUPN1epMvQqWI0PElHXUiqy3WUTZ+
	 JFeoV8P/vzCbIqnko+KGWsONLTbp3sN/BFWAY8b9HuuYhjWVcwtaC1XGT+meZF0twKZ69
	 OsF3RaFqJ+jIEcph+ujOALpKhX4eJu2g75JI+8Voob4DNTbbR16BMJuQDDPFU97YIDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zICWFBBJOyWI57viOk3iCzubTcwsjMeaZC1l0W76GWM=;
	b=eG8ZgNS3KXH7kYCz+CCL6Rup7FcHAWK/mlHXLK0HV7gbdcEGKSbLxz5iUzF8KNOYM8aD
	 yQMIbYTPTn5ExNGnk0ManLX96RVDi2b2r7qFv1VRR83AA1iSj05VLZYP1IS+aNfj5DJsx
	 /4/SPVZMvxMPYR3qP7lS2FjMeTjtjprcNzpLIla6SRxLE7U42cg2cKkcpAEDEvdbUW4gT
	 D8AB+Tvxx5ot7MqdCzJt1SrMrYJlzNt8QT7FMBdK4f0qpxc0dZZBgMUK4QoiGpEF0mml0
	 Qzyh2MSDgGniWsR8t+fcUWeWgeo2Jkv9JU/BPSAu3hFkHQrqOxV6yL/7kCAqElT03KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XK25Gk7E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF33606A31F;
	Tue, 29 Dec 2026 04:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XK25Gk7E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FA091F000D9;
	Tue, 29 Dec 2026 04:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520149;
	bh=zICWFBBJOyWI57viOk3iCzubTcwsjMeaZC1l0W76GWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XK25Gk7EgQDyU2t2JIoBlkbTLNC0CmeVvDeq4/VfxQmwgAjjVcEYSA3K0MZ8G1fxY
	 W6fVkfBoVEY1aIVCtEs9bafAr1CXs/Bzo1ThbyC2C9eMqwZtBecTHsvSmn1B6YApQj
	 7RwZ7AOeyK7ld4r6VgRYaqjMJMhRWE9i4NJY81jquo4oo5tRm98rRIW3kN1HUp/m5c
	 9VvRJUnRlxMnjUJANw4YXaZHnutv+SG7B1F56tiCPd89NdrBj0AepyuTjBC5ahBSw1
	 kHNg+47lXLVwr1idznppJxkm8wGKDdV7NmL+0eJKzJhj/XNwhEF6UTQjTsTbbGoFEs
	 h8x7P+TnxX6Zw==
Message-ID: <sashiko-outbox-291154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/9] HID: hid-msi: Add a commit attribute for MCU
 settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261229044056.600035-6-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
 <20261229044056.600035-6-derekjohn.clark@gmail.com>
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
Date: Tue, 29 Dec 2026 04:55:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: hid-msi: removing SYNC_TO_ROM breaks userspace
  persistence ABI
- [Low] HID: hid-msi: Reported-by and Closes trailers placed in commit
  message body
- [Low] HID: hid-msi: improper Cc: stable tag for new sysfs ABI and
  behavior change
--

commit 2309b5fad4144702869f5a29c817de8374820812
Author: Derek J. Clark <derekjohn.clark@gmail.com>

> HID: hid-msi: Add a commit attribute for MCU settings
>
> Four write paths end with SYNC_TO_ROM, the command that copies the MCU
> working copy to its internal flash: the M-key store behind button_m1
> and button_m2, rumble_intensity_left/right, and the RGB state write
> behind effect, speed and enabled.
>
> Changes without SYNC_TO_ROM survive until the MCU is power cycled, so a
> write on every change adds unnecessary wear on the internal flash. Add a
> write-only attribute, commit, that issues SYNC_TO_ROM on demand and drop
> it from those four paths. The name matches the write-only commit
> attributes documented upstream, qat_svn/commit in 7.1 and
> /sys/bus/cxl/devices/regionZ/commit in v6.0. The attribute lives in its
> own group so a device whose gamepad interface never comes up can still
> flush RGB settings to flash, and it refuses with -EAGAIN while an RGB
> update is pending, since a queued write has not reached the MCU. The
> refusal while a reset re-read is running arrives with "HID: hid-msi:
> Re-init on reset during resume". The replay path that clears the pending
> state arrives with "HID: hid-msi: Defer RGB updates while the MCU is
> suspended".
>
> This changes how userspace interacts, though it isn't a critical
> difference. Users who want the changes to persist will need to do an
> additional step, but most users are using userspace tools that set the
> last configured state on startup already. Every store currently reaches
> the flash, causing excess wear, and the life of the chip outweighs
> userspace ABI stability in this case.
>
> Drop the update_kobjects label, whose last goto target is gone here.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261216152341.uRF5WbXf-lkp=
@intel.com/
> Closes: https://lore.kernel.org/oe-kbuild-all/20261216210153.HjZRsIlx-lkp=
@intel.com/
>
> Standard LED class stores for brightness and multi_intensity reach the MCU
> through the same RGB path, so they also lose automatic flash
> persistence and require a commit write.

[Severity: Low]
The prose paragraph after the Closes: tags splits the trailer block, which
breaks trailer parsers such as git interpret-trailers, b4, and patchwork.
Move that paragraph above Reported-by: so all trailers form a single
contiguous block at the end of the commit message.

> Fixes: 93ff13ed1c4b ("HID: hid-msi: Add M-key mapping attributes")
> Fixes: 95547c53f1c6 ("HID: hid-msi: Add Rumble Intensity Attributes")
> Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>

[Severity: Low]
Should Cc: stable@vger.kernel.org be dropped here?  This patch adds a new
sysfs attribute (commit) and changes existing flash persistence behavior,
neither of which fits Documentation/process/stable-kernel-rules.rst.

The commit message also notes that commit_store() depends on later patches
in the series ("HID: hid-msi: Re-init on reset during resume" and
"HID: hid-msi: Defer RGB updates while the MCU is suspended") to handle
reset re-reads and clear pending RGB state, so backporting this commit on
its own would be incomplete.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index a339c51512fcf..c11aa09ee609c 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -928,12 +972,6 @@ static int claw_mkey_store(struct device *dev, const=
 char *buf, u8 mkey)
>  					    (u8 *)&report, sizeof(report), 25);
>  		if (ret)
>  			return ret;
> -		/* MCU will not send ACK until the USB transaction completes. ACK is s=
ent
> -		 * immediately after and will hit the stale state machine, before the =
next
> -		 * command re-arms the state machine. Timeout 0 ensures no deadlock wa=
iting
> -		 * for ACK that ill never come.
> -		 */
> -		ret =3D claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NUL=
L, 0, 0);
>  	}
> =20
>  	return ret;

[Severity: Medium]
Does dropping CLAW_COMMAND_TYPE_SYNC_TO_ROM here (and in
rumble_intensity_left_store(), rumble_intensity_right_store(), and
claw_write_rgb_state()) break the existing userspace persistence ABI?

Existing tools, udev rules, and LED daemons writing to button_m1, button_m2,
rumble_intensity_left/right, or the RGB and standard LED attributes will
silently lose persistence across MCU power cycles with no error unless they
are updated to write to the new commit attribute.  This affects infrequent
one-shot M-key and rumble writes as well, with no backwards-compatible
fallback such as opt-in deferred commit or rate-limiting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229044056.6000=
35-1-derekjohn.clark@gmail.com?part=3D5
