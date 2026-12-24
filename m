Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128569;
	b=08bd9zGoRZzmEJ7GLyUw55oajscSoo9EuaA9Zv2KmB73e/hpq09XlYwEVuX3yHMuVINO
	 cC6ZV/puUlWke8hUd/JKvQyRxWYU+D3sOnubq0yml/XH7Vh5By0teStzHkEYEvZNQTMFM
	 XlOsjcZY6emDlxHLQMWmMqTMt575/KyCXy0LOaPmgbT/U18SpDLCL3BNk8SUFS6eBihf2
	 WeTdt7sSaoj1ERGSsLnPxgyzeugzjHwXWQ82B2lcu37FxHd1i3qbtjP2o2SYOcN3ama06
	 9seNzAWIxeNMsTPcOrHEB7DZ73DivcXLm/WiuMRqAHO5/0E44uVHn9M+0CcGJ+qpWvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1vYhgnHab+OhhV6Pe2nUz8w8cZZmIjrkCdiOalnS5AY=;
	b=1fCc1ag1GiuSgpR0ctKl8QzrT5TIv/m5pFTtBsf3Dznweeu9azC6RG8bNReUDRx3XLZg
	 FNbxX7b7BOPTer39g9yo9hGwkMWk7OZZwq6UhX0e/0LIWf9jczMzrrht5cjaiYlADgU82
	 IJBx4bcLaYur3aZwKTUmPGMTiCqE8m70teXJ7st8y153zteOm9ilM4b052BmmCQnLDGV1
	 60axNC9XIiF9c0+eNTT2ULME2o4knvWmv95F9NJv7Naymp4ZWT1KSACc2DIP/vjuYxF1m
	 F3ZiH/inKARcGkyzXylAh0UHEpMGFanZVsil34+MqYz1c+yzPkdYgEcQauUMNfT+t9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVpHMmZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE38606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 16:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVpHMmZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE5511F000D9;
	Thu, 24 Dec 2026 16:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128569;
	bh=1vYhgnHab+OhhV6Pe2nUz8w8cZZmIjrkCdiOalnS5AY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RVpHMmZCOTjiFX1G8lhKRUJSSSjvjcgjuB/ESph0IGYPtcljaZ3c3NYB/rnS0ieK3
	 wunHPqx+9m2Sm6Br09f2LX0odSLZbi6bR+7KJiL90OiGu63xu3gzGdUAKE6cSWBI/p
	 AB5eVXN8FqSLhRYa/4bF3hp/H+mLTuiH14DXuMVyAiB4txa4cNKsVupkUFvDVNBDIb
	 d0yQzqJ6AdXXrcF96CIUBRy6U6rmA8XgKLqN4iSJgIyG/7RtYcqN8zKhpj5+8Sv1CH
	 0uWsyE0PKF/hSsSbWcw1bU8xgeDkG+Ba8Dp4NTd762ngL5CSYLPuE3hIvGTHXnKqE5
	 DPAK3lU3ZQjxQ==
Message-ID: <sashiko-outbox-287492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: asus: Accept retval 1 from the Fn+F5 WMI notify
Reply-To: sashiko-reviews@lists.linux.dev
To: "Evan Challias" <evan.challias@tonguechaude.fr>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224155955.111196-1-evan.challias@tonguechaude.fr>
References: <20261224155955.111196-1-evan.challias@tonguechaude.fr>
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
Date: Thu, 24 Dec 2026 16:09:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: asus: Fixes trailer cites caller commit instead of
  c888d0bd055b
--

commit ec1ef96366354dd9a9d0e2caaf0266d6576a8965
Author: Evan Challias <evan.challias@tonguechaude.fr>

> HID: asus: Accept retval 1 from the Fn+F5 WMI notify
>
> On a ROG Zephyrus G16 GU605MV, pressing Fn+F5 logs two warnings and
> forwards KEY_PROG4 to userspace:
>
>   Failed to notify asus-wmi (retval): 0x1
>   asus 0003:0B05:19B6.0002: Failed to notify asus-wmi: -5
>
> Profile switching still works. In the DSDT, WMNB/DEVS passes
> ASUS_WMI_METHODID_NOTIF to EC0.SKEY(), which emits WMI event 0xae (handled
> by asus-wmi) and returns One for known key codes, or Zero otherwise.
>
> Because asus_wmi_send_event() only accepts 0, a handled notification is
> turned into -EIO. asus_kbd_wmi_fan() then falls back to emitting
> KEY_PROG4, which can trigger a second profile change in userspace.
>
> Accept both 0 and 1 as success so existing firmware returning 0 stays
> working.
>
> Verified on a GU605MV (BIOS GU605MV.329) on top of v7.3: Fn+F5 cycles
> quiet -> balanced -> performance once per press on AC, on battery, and
> after resume, without the warnings or KEY_PROG4. I do not have hardware
> that returns 0 to test the other path.
>
> Fixes: 1489a34e97ef ("HID: asus: Implement Fn+F5 fan control key handler")
> Signed-off-by: Evan Challias <evan.challias@tonguechaude.fr>

[Severity: Low]
Commit 1489a34e97ef ("HID: asus: Implement Fn+F5 fan control key
handler") only added the caller in asus_raw_event(), while
asus_wmi_send_event() and its retval !=3D 0 check were introduced earlier.
Should this instead be:

  Fixes: c888d0bd055b ("HID: asus: Add WMI communication infrastructure")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224155955.1111=
96-1-evan.challias@tonguechaude.fr?part=3D1
