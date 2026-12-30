Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637097;
	b=KP6dfvXWwsYWEiHwb3fWcUu/m/8vEgFegs2MM/krHU1g0zuW8uD31ZDJeZT3HbYuUi+E
	 odqjJ7LMDHVfUgylGhWb5aMg0pWSOArQr0Tm0vIELHZ1Ety/lyTyaCkgVcshjmPko4jwi
	 FKE9tIn2peLOA3nTI0j4JlvdsgkhAR2gdsrp5DUU1HSEpP/ZtdD1Cw6vLI5oXna1DN7Q8
	 fHuOW0mkwAaow5zNCsbgJL01PX52WAFsOdVBnEEFrLq4Lt3GV7RSMXyXYzc7jPuHi+ITZ
	 fbM2CEydCyjSj/l4UKlv1H72ajdh7XvmqkduGUIcoe1CmmdwWhSvXn+Xa+qWJ1Q3mtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tK88esq66Ki1ZMUpRVRlHFtFSljB1flOjMmmtDk4zYg=;
	b=t+QbSNLZJjy4t4fdrqvr5AV8fTu36ABIEy/KHYojn1QScYhVe+5716uQ2vtItCHRNTnr
	 FJixsOlL64R6VL2iZw8l1wP0tDnhtvgRobgTAA5O4utsWDJRhnVat8TvtbW9Dq83dFjyF
	 WbXC99YAlQuoGyfnuZ96zTEbweufuagl3KzmkbOfzRs6d+2CoiAROHDWjeHCofdd/xeFY
	 UZl+xGbEJs/EJXeTMQlrfc9g1k1TCKQln5bDpJHJ9wIebS9LPl72576ocQj+Qhjo0+zeU
	 qp7YF64BLRHxPL0wJtA5Kiu/7f6mI+nxvQwPhOIhopTdmR+vbtRXIXAtI6DLA2ZVxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnMJ75wv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1539606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 13:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnMJ75wv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80DA91F000D9;
	Wed, 30 Dec 2026 13:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637097;
	bh=tK88esq66Ki1ZMUpRVRlHFtFSljB1flOjMmmtDk4zYg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PnMJ75wv7SkgqE339sJ6KYVPyBOV5Vgi5pL0qOws9jklmPsrOrIsdWHYXPutEOTrK
	 /CShq+e2bAX2jAcK9kQtQienC/2jXK40XwSrwJSA25ftJAasKY1jFdDKCV1cBIxPr0
	 x4fBH7v+PtrhYirgtdl8hmujtNtndXNujH6QVRcFibcX8gOGF13VXnU1hFRLz6h6KQ
	 cUTVfLrLH9JFKxEQyG5N/2vSFdwDHJP62xFsMxhbrLe7VnLUpZhLvvWHksMJZZKSE2
	 oLdnRu92APIpyJjyTvkmnc4lJzlNpEo94KCY9X+ESHmEpbj/Ww1tPZZhUz/tqN2ZwH
	 qGyA+be72aeng==
Message-ID: <sashiko-outbox-292854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] Input: xpad - ignore short Xbox One packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <lgs201920130244@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261230131550.1745039-1-lgs201920130244@gmail.com>
References: <20261230131550.1745039-1-lgs201920130244@gmail.com>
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
Date: Wed, 30 Dec 2026 13:24:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] input: xpad: xpadone_process_packet() comment left on wrong
  helper
--

commit a4575be564b4b83ea8d35d63e1cec9ab3c5ebaa1
Author: Guangshuo Li <lgs201920130244@gmail.com>

Input: xpad - ignore short Xbox One packets

This commit adds packet length checks for Xbox One interrupt reports in
xpadone_process_packet() and splits the per-command and paddle parsing into
dedicated helper functions.

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 4e4374ed8d29c..e27bb4c5fb866 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c
> @@ -1062,176 +1062,242 @@ static void xpad360w_process_packet(struct usb_=
xpad *xpad, u16 cmd, unsigned cha
>   *	The report format was gleaned from
>   *	https://github.com/kylelemons/xbox/blob/master/xbox.go
>   */
> -static void xpadone_process_packet(struct usb_xpad *xpad, u16 cmd, unsig=
ned char *data, u32 len)
> +static void xpadone_process_virtual_key(struct usb_xpad *xpad,
> +					unsigned char *data, u32 len)

[Severity: Low]
The banner comment above this function still names and describes
xpadone_process_packet(), which was moved below the new helpers.  Should
that comment move down to xpadone_process_packet()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230131550.1745=
039-1-lgs201920130244@gmail.com?part=3D1
