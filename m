Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089506;
	b=tj0meCfFzwq82FvKtKNuaKQD5Uj3KrryeuvA48joDj5CScpF3I+asew4MeY5zZWOztNO
	 GTN7Q/+NEzp8eBpfBqQsqeoqI30pVlYm8mqIxlidY0pQN7BSwBFDw4DbxnyQeaFl8XvvA
	 0DXpR3or+GgmQ8v/pn6r5maNWYQf/VEfmGzoL8RKCEvJdA1neX9Uyw9CjMbIdDulZT8D4
	 PGzV2ZnqfInIR6LOa7Oj05kfFsW9KbAGWf/xT1gwBBrcoJL/DbenGf1UoSqRfmCktotJn
	 OgsBdsnd63hiFE2+1ZPFySonxkGbw/QHLoyCDq5zjyIzRBciJIHwbn/cN2+jASV0rNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E3odeJaK4jePJF2MgdI95nmAwgvTA9/KCypeMWb+Yzo=;
	b=fl6ZE8teAwlRvbzRYKuevHMmypp0AlS4pOnfJs7t1oFEbHBf8mm7KkmQ+mG6Ungau7Ur
	 KOyYc9kT4D2s0DmKZ13ByuI1I+d1EbXpBn0lBCTm51yP9IDvtJsLJxNOKASJHH3jNMsqV
	 8QRnZmQsmcAc88xydtJli/Go6TckvpDj1pRM4Zr4oM2cFKUQe9h/Pp2fKO2FrVlmN6Z8x
	 I/ITI+RYvkuIHfrFq/3b7vro1Wbec/DWo25mHtx8P9os7Vd9lFlyoMsNxpYGzgpc/b4X7
	 FFpWtW6xpTTlOeDfzKwnt+IYJmxiTFCTDpAVx5FgtAa9G7yXtFrBWqtXeZkWS8jroKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6Lh0tEg;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B51606A31F
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 05:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6Lh0tEg
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38af265f23cso5010326eec.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 21:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798089505; x=1798694305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E3odeJaK4jePJF2MgdI95nmAwgvTA9/KCypeMWb+Yzo=;
        b=n6Lh0tEgEsAwcOP3yG6CcKdMcDj1rVFI/j99GwvV6hz/vNsl6eHKG/yG/nxhoLHrr7
         4dvenmrjiieQnTTZOR5EntUAx8p/aki14HXwWrBeumti5/gqCdOxvWEd5yqbWdM+Ad5t
         +cjOpSQQSY8ZOGawBqshcLTpLfRR056vG+HdngtJOu9vKBIKYtNvsHg56++o1FzILWh2
         DyQ0st6FicxcjhuoN/pqv8Q2ETSZUtAFThn9fO8F/p5aK6qaGodqJo08XZb7hzzzPVI9
         vGOHJFJ4Ns56U0RUe7CQRj1qdk4WwTmf2CkiA82ZrotCnPPHD5SI6muD2SxDfpNudOeW
         DNrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798089505; x=1798694305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E3odeJaK4jePJF2MgdI95nmAwgvTA9/KCypeMWb+Yzo=;
        b=vGP6wTXi+F2PgLZcQOx77lWe3uExad6tDngDOifjcmXh3tvHbvVQ9b4QzUdNNh2/Nd
         k0Pk7smbK4K2yQJLmjFwxX6VGSGv8T7C1i7gGrMqBwXSAvXs0veCABbm+475gyMSZZsw
         30tyoRKNjM0tvTIhbEkgk5HjFMklFVzCFD8rEDemm9WbgmnV+hTPihYkWKTQhBZ56UM5
         JtEWKMVZYZVjc7yAka76SajoAKjvUo5I5ohJIoz31MpgSmsUkYV/NqgieS2u+LAhtIs5
         Povig/l5KcXTJdvfHi/3L1ds37KdGH+mWaZ0Gc3ySnjgjjiqYgGc3AOeiZmwRt2Fqt7C
         bCdg==
X-Gm-Message-State: AB4q+uH3QIn7sOCTUPMmESq57vkR7ZvRpHYAOYyr4wiix8Mx2SwfIIvA
	VESHlyBnAWf4Uen2SByex/Oe2/ui9sBkEVxlQteGScGFOiRo79i1R/zrA/IsRw==
X-Gm-Gg: AZFdTZcpTPShHV1zqG1qW6DfBILnnYFUyKIaax8Ol/rQDdFVuajcG5O0aKROi7beQok
	BQN/5n/z9Aj1R5XMklyjDda9BOgavnJiAq+GroBXNNKq9paFTxV/FOsXtX3UI4WUekg+8Cle5mT
	2HK+q562x5d+6GqB12edMCkbcrUs9HWifIhAE0bqaXcV8hyZCy/04DSCdAbo01/6V5jW0eMcarg
	zDm87Ixcxl96urK1Mov2eT2KaqzNG6+hYbprjBUPpW5VXHRQOmUzRLgkKyt/i6oCvjz2Alqk3/B
	1lbzWmapFsV7RDcV0F0bRE3hZ7OoVcYyyV6yfTE9KqNiRqiUix1hvCq0h7q7wg2HVNte0s3ziP+
	tLyzqlZ/GSTJgpZqesRRpoaKPeN2nnMngIcXWtcZIXRxnKV7DK5VpgYsoEUbAQLWlkEOzcmSuja
	TJLE2SmEGGwPxojFFK6/TtoOiDfDCcQz49xo8VEyhp2j7O95GajszHtt8HUruiBtTgw68LPq3kc
	I7olWlQgjVy1CzPMxIZUjf+zkh91BpGAHTTs+WiFxvIlY8oA03O9ItSFJtcMmndMYjPd3vfG9Vs
	P/TPs1I0rhUXhOVVWHov8s5G7FQGe+ZvGz3OJdnauSeupi0JAZHwZS8IGrd/5hdJWH9MlNBuhDp
	qq08gO1i8MMY+5+U3dBKoLV0wrdEhYiWGlbHtieE=
X-Received: by 2002:a05:701a:6959:20b0:1b7:7637:2517 with SMTP id a92af1059eb24-1c9b75ff4ecmr6935449c88.8.1798089504979;
        Wed, 23 Dec 2026 21:18:24 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm54417223c88.11.2026.12.23.21.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:18:24 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Vicki Pfau <vi@endrift.com>,
	Denis Benato <denis.benato@linux.dev>,
	Roderick Colenbrander <thunderbird2k@gmail.com>,
	Sanjay Govind <sanjay.govind9@gmail.com>,
	Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
	David Heidelberg <david@ixit.cz>,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
	Linus Walleij <linusw@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] Input: ff-memless - fix live updates, state, and timers
Date: Wed, 23 Dec 2026 21:18:17 -0800
Message-ID: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This short series fixes three bugs in memoryless force-feedback effect
handling: updating started effects with stale replay parameters in
ml_ff_upload(), clearing FF_EFFECT_PLAYING prematurely across updates
and gain changes, and mis-scheduling timers for infinite-duration or
overdue effects.

These are standalone fixes and also establish the FF_EFFECT_PLAYING
invariant needed for upcoming sleepable playback and suspend/inhibit
rework. If you have force-feedback or haptic hardware handy, I would
appreciate it if you could give this series a spin and let me know how
it behaves.

Thanks.

Dmitry Torokhov (3):
  Input: ff-memless - fix live updates of started effects
  Input: ff-memless - preserve FF_EFFECT_PLAYING invariant across
    updates
  Input: ff-memless - fix infinite and overdue effect timer scheduling

 drivers/input/ff-memless.c | 81 ++++++++++++++++++++++++--------------
 1 file changed, 51 insertions(+), 30 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

