Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959131;
	b=j3U1gHzPKTvN1ionIrDaYlspV12YUKPCOkw6zTM0uItq0r9te7iVSRmOwGZkM+9c4jg4
	 VH0zqXe3NffV45hG3/4II28eWuDmmq+OxsdmX49/tiAUTJdxdHckhG3kNMuaX8GcWwlgv
	 Df7HQfGaEffT+eRW5/s0/K75m3mZ/+cVlOJF4fgwc8V9WedHxA+tblfLAd26Yl34LJkGI
	 dB/uWd8MFI6QBSq2g4cu0ANbiW/kv/jF3KxyhuItCuSk+PV9x31rOaMESncuIbDQfhFX0
	 nK2U9t8iusA9dz9+U95TjdVqZvgkEWv+yMxu250f5XjUJahxF5dTFf3DISeoh0/ksjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jQ27cKX5b4iogw6lNq2ubzKvWDf7Ym8oj/cT3OsYLYY=;
	b=Lplkmr062WI7arR4DuyiynZxfxLDLzVl4w5BvldBXjkW7l9e+SOCbjdepP4bYO1Zh/1G
	 xy7dRGrKD9QqJ0AqcaBMxMiXKbtfuGftxMt+Aycy4TbOatcR30wWHKaTo2mYOzGzIyRFF
	 LROXLeUzLZJW7BLwgaLjXEP42QCI7hZVBXP4wPINeqoSZAAMO1MABiw0Fkn5EPs/gYNzn
	 xi4sIXxEgi+NRjCFj8t7yVK7kKAiB7oAZSUxliVol8dw+y59GBd2DCOJcsUN5/Qt3i552
	 mazODEI7R/4vU7I+vrMu8E0K9HbuWKeGbd93ezrhovwR0xJxKSugsBKH4VLSxmIoDpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPeauzLV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FD9606A325
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPeauzLV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DEE51F0092B;
	Fri, 11 Dec 2026 03:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959130;
	bh=jQ27cKX5b4iogw6lNq2ubzKvWDf7Ym8oj/cT3OsYLYY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BPeauzLVT4BkbiqVHX6rYgp2E1v191HJL/ohQm7Ghm1Hq2frlWmnq3fh+ICcyh+Fo
	 oo9YjuSe16XV18zWvNHoqt1Syi5nFKsC6KrmPxbZUVnWq3/NWVESdYi0jtKcCaaIlc
	 gwrl2j+LfPWVWiT1tPbM+FtP3tLbAttK6IC7pydXILxkh4Z2V6UK9+htBMQcfODDDu
	 4j7G2L45cGyDvN/2ipT6oDpvMkU1i0utuHNBsebrZf89xKIHABTGkjUGih/Ftq7SnL
	 0X9O4HnAyYIl0uMZ0iOO1on18TvbDTE/QGCOsswPBezO7f/xSPj99aJZNXqTwS6iI/
	 QWFyuZgH/bvCw==
Message-ID: <sashiko-outbox-262461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/44] HID: pidff: Refactor pidff_find_reports
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-22-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-22-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:18:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: pidff: incorrect 1-based index comment in
  pidff_find_reports()
--

commit ea5eb32dcbdef5d12acc35adf97778f3da09ddbb
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Refactor pidff_find_reports

This commit refactors pidff_find_reports() by factoring out the report
usage check and debug logging into a new pidff_set_report() helper and
removing the redundant hid parameter.

[Severity: Low]
In drivers/hid/usbhid/hid-pidff.c, pidff_find_reports() at line 1377,
is the new "1-based index" remark in the comment accurate?

In drivers/hid/hid-core.c, open_collection() at line 202 assigns 0-based
indices starting from 0, and callers such as
hid_apply_multiplier_to_field() at line 1147 index hid->collection[]
directly with usage->collection_index.

Subtracting 1 in pidff_find_reports() steps back from the field's own
0-based entry to the preceding hid->collection[] entry to check the
parent logical collection, not to adjust a 1-based index.  Calling it a
1-based index could mislead future refactors into off-by-one bugs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D21
