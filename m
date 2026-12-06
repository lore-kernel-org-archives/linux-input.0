Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.56.97.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796547887;
	b=E2rY2eK1E6P+uQlruInBvXmweVYWfNOSjn6mhqVDhKSMOX6TQ/yhmwjp+mJTdk2GrsDm
	 58oDENRGHtC+HP6gL9KR7/Rly3y9jrxFdvEKWWvBt/LAuD9hjge7ytYbE905+EhGeAsA2
	 xBLJApEa70VIhYYaimRrS7bYuuGKRGLXlxLpgTQ/Qoa+wMenrrgX9R0hjgP6VTv1C7HU/
	 XO2XTo7XZpj1soVgGeNkD9h8CwlwszcHs73GLWV1eMz6jhgDpqJXXwroIb5Qau/kr+VBn
	 8hjT/NtEU3FNPSins0aRjKyYl8l3EX1mxFFCmhjZvEirvZK15SGwoeftRc5pwoB1JSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547887;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-Rspamd-Queue-Id:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spamd-Result;
	bh=Dt8kqd6V6TA6cQHYUixkiabYxpJgQlYXTq/29F+RN80=;
	b=RBeTtSOwWroVJD+FVQxnKFylVKr4wSHMZNo36+ulQ66V9SYsgyssvEC0ZvPlSYqeyvWY
	 Hb9RbLXP7oijWXR8QINGvl/buQtV589+1NoPiPG++PQGIQrdME+a2IvNA0XOMyUAhHRjD
	 qESAMiNtYh1My46RZdtHqzwNkVbFET0aGuitpp/Tum2+u6mB9kpoKW3yaR7cvHRWV5Rp+
	 LtviYyE2kTiInSJIS0oLPR+eIgbeCSMkXMajjI/J8JWKUe3yEI7TDLPCJA4sztEb1IlIX
	 MJi0aj5YFDFgW9n3Xjvr6IzyZQQ/Rd/bhBxnaehhMWkGam3QKbG9bcNKNtJ0iJLDrXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aosc.io;
	spf=pass smtp.mailfrom=aosc.io;
	dkim=pass header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=Dni3o4Wl;
	arc=none smtp.remote-ip=149.56.97.132
Received: from relay1.mymailcheap.com (relay1.mymailcheap.com [149.56.97.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1C0606A688;
	Sun,  6 Dec 2026 09:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1C0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aosc.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aosc.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=aosc.io header.i=@aosc.io header.a=rsa-sha256 header.s=default header.b=Dni3o4Wl
Received: from nf2.mymailcheap.com (nf2.mymailcheap.com [54.39.180.165])
	by relay1.mymailcheap.com (Postfix) with ESMTPS id E18EA3E98D;
	Sun,  6 Dec 2026 09:04:39 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.38.223.107])
	by nf2.mymailcheap.com (Postfix) with ESMTPSA id 1897B40073;
	Sun,  6 Dec 2026 09:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aosc.io; s=default;
	t=1796547878; bh=Dt8kqd6V6TA6cQHYUixkiabYxpJgQlYXTq/29F+RN80=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=Dni3o4WlBUOh9fjXPmeZ2aXw4NQ9545FvzWP4lENyd+HLfFpkEh/6MSXEjuP6rIiZ
	 2r+qQrTK4UpyViM+V7lVBt3ZO2tcveTS3HorQQRhDYxZdTqMIujK6an+COTKvaLpuE
	 WLmz8lDGeZV11gXaYGMvBGftYMe/ozWjaBI6WQNI=
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by mail20.mymailcheap.com (Postfix) with ESMTPSA id BBFD3E1EFA;
	Sun, 06 Dec 2026 09:04:32 +0000 (UTC)
Message-ID: <591607deba0be8543cc6cca549f796cbf826950a.camel@aosc.io>
Subject: Re: [PATCH v5 RESEND 0/3] Add Nsiway NS2009 resistive touchscreen
 support
From: Icenowy Zheng <icenowy@aosc.io>
To: founder@crepuse.com, dmitry.torokhov@gmail.com
Cc: krzk+dt@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, conor+dt@kernel.org, robh@kernel.org, 
	devicetree@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>
Date: Sun, 06 Dec 2026 17:04:28 +0800
In-Reply-To: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
References: 
	<179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Rspamd-Queue-Id: 1897B40073
X-Rspamd-Server: nf2.mymailcheap.com
X-Rspamd-Action: no action
X-Spamd-Result: default: False [1.20 / 10.00];
	SUSPICIOUS_RECIPS(1.50)[];
	R_SPF_ALLOW(-0.10)[+mx];
	R_DKIM_ALLOW(-0.10)[aosc.io:s=default];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ASN(0.00)[asn:16276,ipnet:51.38.0.0/16,country:FR];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_ONE(0.00)[1];
	DMARC_POLICY_ALLOW(0.00)[aosc.io,quarantine];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[dt];
	RCPT_COUNT_SEVEN(0.00)[9];
	R_DKIM_ALIGNED(0.00)[strict];
	RCVD_TLS_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_TO(0.00)[crepuse.com,gmail.com];
	LOCAL_OUTBOUND(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DKIM_TRACE(0.00)[aosc.io:+]

=E5=9C=A8 2026-12-02=E4=B8=89=E7=9A=84 21:45 +0000=EF=BC=8CMizuno Miotsuki =
via B4 Relay=E5=86=99=E9=81=93=EF=BC=9A
> Add the Nsiway vendor prefix, hardware binding and standalone polling
> input driver for the NS2009.
>=20
> Changes since v4:
> - Remove the review-attribution sentence from the binding commit message.
> - Add Conor Dooley's Reviewed-by to the binding. No code changes.
>=20
> Changes since v3:
> - Require vdd-supply following Conor Dooley's review; keep vref-supply
>   optional, including for the 10-pin package without a VREF pin.
> - Manage declared supplies over the input open/close lifecycle and retain
>   an outstanding enable reference if disabling fails.
> - Use a named I2C device-ID initializer following the bot review.
> - Preserve Conor's Acked-by on the unchanged vendor-prefix patch.
>=20
> Tested on UNIHIKER M10 V1.2 with the real vcc_io regulator: touch, releas=
e,
> dragging, open/close and inhibit/uninhibit passed. Tests used a validatio=
n
> module and a temporary live-DT supply property; the final DTB has not bee=
n
> booted. s2idle resume passed; deep wake remains unresolved.
>=20
> TSC2007 reuse was investigated, but polling and raw-contact handling stil=
l
> need separate policy and TI hardware regression coverage is outstanding.

I originally only implemented polling because the hardware I used then,
Lichee Pi Zero, didn't have the IRQ pin connected.

BTW please Cc uwu@icenowy.me if this patchset will be updated again. The
aosc.io spam filter works so bad that the mailbox is flooded with spams, so
I now rarely check it.

Thanks,
Icenowy

>=20
> The board DTS is a separate Rockchip series depending on this binding and
> the previously submitted common I2C2 enablement.
>=20
> Signed-off-by: Mizuno Miotsuki <founder@crepuse.com>
> ---
> Mizuno Miotsuki (3):
>       dt-bindings: vendor-prefixes: add Nsiway
>       dt-bindings: input: touchscreen: add Nsiway NS2009
>       Input: add Nsiway NS2009 resistive touchscreen driver
>=20
>  .../bindings/input/touchscreen/nsiway,ns2009.yaml  |  79 +++++++
>  .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
>  MAINTAINERS                                        |   7 +
>  drivers/input/touchscreen/Kconfig                  |  10 +
>  drivers/input/touchscreen/Makefile                 |   1 +
>  drivers/input/touchscreen/ns2009.c                 | 230 +++++++++++++++=
++++++
>  6 files changed, 329 insertions(+)
> ---
> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
> change-id: 20261013-review-self-ns2009-v4-20261013-693ff98b425f
>=20
> Best regards,
> -- =20
> Mizuno Miotsuki <founder@crepuse.com>
>=20
>=20
>=20
>=20
