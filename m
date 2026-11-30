Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056307;
	b=N2ZHOdbI8cZmSi2P57VINgo5mSgOb/3GClVstVi3xjA5Ni2tNqffFNG/++x2suUnOBMT
	 WTHL0x1SZ7ZipEEmSA7/MbcSTZetMCBUUk/WdI5WOfTcjfcWKYDCXAoQESBZnfm69udzi
	 V0dvtWDwQAjfmhy4BUDdyY9wdcqR7RhaJO+plQWvZOK9b8WwnfyFsudzBI39yUcz+257D
	 NGHZmaB0dbkEcuswe6C9sqgWjha2LtK1E3WIjWR4A5AtVBEwOjnrfuDeiAVLRvuJpvqER
	 uL/GUb5TgAwph8Fx3qAmcgCz+BcSmAIkZp2b/zUk+JrXZVaCaUOjG1wQNMjtopglGkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=ofoRPSD/awe+WP8Bc7/9HphmVuzj9DXe79suHkRSlik=;
	b=NLqSlnD8p3XDAgvybsHzdxkZQS4L2ZCD8ARFktPEIK10HG7uoB50Ux3TuVuQcXScLxCg
	 vgUnvHvOpOiOSiDLyW0kHb5a4WwnYdn2/QLue9zgw39WIe79u6VNSjabe92m2U8Rcrqe9
	 rPuKvm1o9Hx9Gpz1uUwN2CyAltrhc2s3kA3bumhk62D5jU7iA60HwA/HpLKct/6v+ugjJ
	 7FFOLAme+abWv6ODRL6QylQEHUk7DyHCmIKxLCKDMgVDdxx+htt/0SStI8RDItAShAhZW
	 e1aXa85aFksuVRPM3UbPMFOTDi5c1zidfxX7Yl5m2kzQufydHKhI/l0exCzYSjOX5aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=PwANaKBE;
	arc=none smtp.remote-ip=188.68.61.103
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBB9606A31C
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 16:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBB9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=PwANaKBE
Received: from mors-relay-8403.netcup.net (localhost [127.0.0.1])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jdV0H5fpZz8L6S;
	Mon, 30 Nov 2026 17:31:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796056303;
	bh=1eoNgerzuwlsmXMtOhmTE7q2cuuBYdGqkKAlLOKe5x4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=PwANaKBENJvxzhw/gtXaSqvrxkMhHxE4eQKkWvBGiJgbiEhnsy7VjQLT3bHux2i5y
	 muD8ZnHShTEAxlcaDIZejazkugnFO26EfyN1H0pFvBn/DNmd+hOIENLcZEVoz4HQ/v
	 slsYY+aLaJawrUmAjvUGf/Fv86v0oYCHn48+OspGSCm/mHNs3Wpovxzb6t1+QpD94M
	 Yar3qUcPj/ZqxOo2jUXZbIYIELZSia/bjZjPfJ6mZCsoRbiN+CakOFco9ZhzWiWlgf
	 vDWiIMlKlVqVVX9k4rns9iCqcr1WJsQVdmhcQIxwTHQXq31feLBfPZyhgCIuN193vr
	 pZzwr+N/dBdVQ==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jdV0H4yLKz8K2Q;
	Mon, 30 Nov 2026 17:31:43 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jdV0G0WBLz8sb7;
	Mon, 30 Nov 2026 17:31:42 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 3B02B5F957;
	Mon, 30 Nov 2026 17:31:36 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <2d78dce1-b0ce-4244-a10f-de36e63e3a96@leemhuis.info>
Date: Mon, 30 Nov 2026 17:31:35 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] HID: logitech-hidpp: Signature M650 Bluetooth side
 buttons broken in GNOME/browsers
To: Felix Plamper <felix@plamper.com>, linux-input@vger.kernel.org
Cc: jikos@kernel.org, bentiss@kernel.org, hadess@hadess.net,
 regressions@lists.linux.dev, edouglas7358@gmail.com
References: <74ce70a8-8faf-4bf0-8967-e5b4a4418ced@plamper.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <74ce70a8-8faf-4bf0-8967-e5b4a4418ced@plamper.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179605629657.2526438.3247829231494776425@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 3B02B5F957
X-NC-CID: RetutUNFfG9N5ec1OwJYFvdDB8FbS0Y2FJFrtVCULp8epab7xzo=

On 11/24/26 14:08, Felix Plamper wrote:
> 
> After upgrading to Linux 7.3.4 (NixOS 26.05, GNOME 50 / Wayland), the
> two side buttons on my Logitech Signature M650 (Bluetooth ID
> 0005:046D:B02A) stopped working for Back/Forward navigation in GNOME
> apps and web browsers. The same mouse still works as expected over the
> USB dongle.
> 
> This appears to be a regression introduced by:
>   HID: logitech-hidpp: enable reprogrammable buttons on Signature M650

FWIW, that is 81a2f7801c11c7, merged for v7.3-rc1

You used the word "appears", hence: could you try if 7.4-rc5 is still
affected and if a revert fixes it?

Ciao, Thorsten
> Before Linux 7.3 (and still over USB), the side buttons emitted
> BTN_SIDE (275) and BTN_EXTRA (276). With the new HID++ 2.0 diversion
> enabled for Bluetooth in 7.3, they now emit BTN_BACK (278) and
> BTN_FORWARD (277), which GTK/Firefox/Chromium seem to ignore for
> standard mouse Back/Forward navigation.
> 
> Remapping BTN_BACK -> BTN_SIDE and BTN_FORWARD -> BTN_EXTRA in
> userspace (via evremap) immediately restores Back/Forward navigation.
> 
> Wouldn't it make more sense to map the diverted 0x0053 / 0x0056 controls
> to BTN_SIDE and BTN_EXTRA instead of BTN_BACK and BTN_FORWARD so
> standard Linux desktop navigation doesn't break?
> 
> Device info (libinput list-devices):
>   Device: Logitech Signature M650
>   Id:     bluetooth:046d:b02a
> 
> Logs:
> $ sudo libinput debug-events
> event16  POINTER_BUTTON               +390.788s        BTN_BACK (278)
> pressed, seat count: 1
> event16  POINTER_BUTTON               +390.953s        BTN_BACK (278)
> released, seat count: 0
> event16  POINTER_BUTTON               +392.506s        BTN_FORWARD (277)
> pressed, seat count: 1
> event16  POINTER_BUTTON               +392.701s        BTN_FORWARD (277)
> released, seat count: 0
> 
> After Remap:
>  event17  POINTER_BUTTON               +0.570s  BTN_EXTRA (276) pressed,
> seat count: 1
>  event17  POINTER_BUTTON               +0.773s  BTN_EXTRA (276)
> released, seat count: 0
>  event17  POINTER_BUTTON               +1.635s  BTN_SIDE (275) pressed,
> seat count: 1
>  event17  POINTER_BUTTON               +1.808s  BTN_SIDE (275) released,
> seat count: 0
> 
> With USB Dongle:
>  event19  POINTER_BUTTON               +2.828s  BTN_SIDE (275) pressed,
> seat count: 1
>  event19  POINTER_BUTTON               +2.835s  BTN_SIDE (275) released,
> seat count: 0
>  event19  POINTER_BUTTON               +5.003s  BTN_EXTRA (276) pressed,
> seat count: 1
>  event19  POINTER_BUTTON               +5.010s  BTN_EXTRA (276)
> released, seat count: 0
> 
> #regzbot introduced: v7.2..v7.3
> 
> Thanks,
> Felix Plamper

