Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758388;
	b=bxbrwylkUYBTQue1SC7r9q5oZbm/zotWPS7nCFumf3+B3JGfB8I+1v7KnTSzPyWSyfS8
	 JEjXVbiZjE9kvpJH1MXTe6Rn522KNffGXPaVIyIivovqMoe9F6yNBmeol7tegU23X8yvm
	 O0rp75rSH8QuEkp52Qmf4BIbRWJsq/g/gTQ+q1oB5ORwMzd797qOLo4ZEXBVxi1lQEWv1
	 zC958o2lCp31pgj12kO3bkRqsUBYQ/qhJ3mkt2+2bfSs3LzXQtMeRGdQAW4bV/FBRDF3G
	 l1ar+NrO7pxYABg7ipyzg9NsWe5YCvCwi1pzbob6+i177580naMc8Wq9gVz+nfd4/MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758388;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=tKX6oqW5hkvSwpDsTYP1PgXjbbvyjg87Rx0CPQG20gg=;
	b=nXuE+7EjfOTZppKnM5tSB0hYYU76HWCAvE81LTDRHY+uxNOR+MNj+W0Wb68PhbzeWobN
	 wioJONm/mJAslAqkGcb3DGtp9rB2h+LS/bi4Oqi/hQw7/BPMvzYpsCVZ6KiBGLlpjvXfX
	 fn5cq1bFz1ABzpjHVhEYiRMNLZ2Ww1EBRSOsHwrzVnzWA+75QJf4idYFv2ipvmCxTpzNo
	 1/S+yubw/5nG7j2/j/HydFd6UfypsrQ/PAwEGwmU4bZxZ09Lmr0eMmhk2+4F/NQaCbBMn
	 Xq22R3+hz/ofEXteY0AcXDOKZcNverRRB35WhyLnEmgCI0rCWDWq0iqnaSCTeQ0eKDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="D/IYMBup";
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB57606A32F
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 19:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB57606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=D/IYMBup
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796758382; x=1797017582;
	bh=tKX6oqW5hkvSwpDsTYP1PgXjbbvyjg87Rx0CPQG20gg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=D/IYMBupMiudMWtPKMX/Vdb/dHO9Al8tbObvTwm8viW3MbvUwTbQdKcqbXCCw+GaI
	 VPs0FZXaGxVsUMTZrLyY9qwN6e13wGlr843rC0sTv1yQNjtgn9xbIFtQaOilMDaULo
	 32GF2wIxd8amFC58n4ldCezmfQ4IhNwS/99pT3d6ryyUfo2Q08QLpOlKGxT6BWDPp1
	 QtuagYZ0MU2ejofeRlPIvKalynw7i+1FVJqRCU1S2WSzjLtImp0QtV4Aa6QptFisgn
	 QqwLjhR5eMJZ9IebUlNsNUTRAnw/ZvS2IayDiEx+gPZPFVenWUjkzOCYAccR0zFml7
	 OCmQ1Nw+wxj1g==
Date: Tue, 08 Dec 2026 19:32:56 +0000
To: srimanachanta@gmail.com
From: Benedek Faludi <faludibenedek@proton.me>
Cc: bentiss@kernel.org, faludibenedek@proton.me, jikos@kernel.org, linux-input@vger.kernel.org
Subject: Re: [PATCH] HID: steelseries: Fix battery reading on Arctis Nova 5X
Message-ID: <20261208193254.178231-1-faludibenedek@proton.me>
In-Reply-To: <CABMjph9Cvw99WHeGkaHC1O0ucpr6gHkTUf=mMAfuYi2Hix1gRQ@mail.gmail.com>
References: <20261208161359.97848-1-faludibenedek@proton.me> <CABMjph9Cvw99WHeGkaHC1O0ucpr6gHkTUf=mMAfuYi2Hix1gRQ@mail.gmail.com>
Feedback-ID: 192294384:user:proton
X-Pm-Message-ID: 06db7bdfaa384135cd6231695b87a695d0393c3a
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------6f136d16c374b8eb468ab5aede253c475486305d17598ec444ab36dfb1d24ca0"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------6f136d16c374b8eb468ab5aede253c475486305d17598ec444ab36dfb1d24ca0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
From: Benedek Faludi <faludibenedek@proton.me>
To: srimanachanta@gmail.com
Cc: bentiss@kernel.org,
	faludibenedek@proton.me,
	jikos@kernel.org,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] HID: steelseries: Fix battery reading on Arctis Nova 5X
Date: Tue,  8 Dec 2026 20:32:54 +0100
Message-ID: <20261208193254.178231-1-faludibenedek@proton.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABMjph9Cvw99WHeGkaHC1O0ucpr6gHkTUf=mMAfuYi2Hix1gRQ@mail.gmail.com>
References: <CABMjph9Cvw99WHeGkaHC1O0ucpr6gHkTUf=mMAfuYi2Hix1gRQ@mail.gmail.com>
MIME-Version: 1.0

> Give the Nova 5X (0x2253) its own device_info entry and parser

Thanks for the review! I'll do that and send a v2 patch shortly.

Thanks,
Benedek

--------6f136d16c374b8eb468ab5aede253c475486305d17598ec444ab36dfb1d24ca0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wqsEARYIAF0FgmsYW2gJEHmtxb8gjD0ENRQAAAAAABwAEHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmdQoKV1/fjbtfngTsxHZnyXFiEEXD4Z308xPYDZ
EXDZea3FvyCMPQQAAPYBAP0c3eq2BaQbN5NrgvbkO+UY5RCovwEIzCcX9L6F
mQsfVQEAv04BJmlaNZ4xMYz7RTb3UgbxqN40TEdOb38Br9Dt+AQ=
=pnaL
-----END PGP SIGNATURE-----


--------6f136d16c374b8eb468ab5aede253c475486305d17598ec444ab36dfb1d24ca0--

