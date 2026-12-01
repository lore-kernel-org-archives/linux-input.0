Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128882;
	b=efR+Ml9FbdBRe62KXDw5c0c4SlG4I2G7Hp7fCdaFyREYqlDj8AkGTX/BWcfVcHJ/Olih
	 xw+JzNeQeFN9yQnfaCp23Jgt6lZ2nVj5+DoyPXg69WH/IBGghVzE1R3P0TKaR5uwSqzFn
	 aBNkE2qJwR/0Udg8xb2Y2rm6IEa6D7FKrzhcQJRkApwAxcRjPe8/zjL57a/m225pTZ5k1
	 khwaD12iq50GMwgKFUIs26WWqR/d8SDGeI1T1W1ImzMWqeUENAjI907u61kzzvoVTSqhS
	 9fji3pMSnIYSrWUnhteDoY46DIvALwkbrbWho+IHRuwOEE1PwCzBUk7vr0oSPe609rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128882;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=iw1lb2NE6moqmbqOMNpUeqrmawHAtc3dQZ02iqTIKfw=;
	b=QsbIWA6jW0eOONEU/lXmvseCUb6hsNr7947z1AfG1cX0pzdCURZ0LgT00vUY36I/cnBx
	 4EOXX10ZFnIL539z5mEoz28rNU4VO7+9KMzJ+E2H+wAPfm7v6KG+zrgGR2t4AiiF/QzEL
	 bMrgQq07b23vp13EGNqxblx2kXlywM36lkPpdUGlVSwn5RcYH0F1ohujIsX2GV5A4jUJg
	 BRKASXjth+TwwOe5Hy1S3/hpu0i2q0iarFvrtcsE+xVEnUFzZ+X4coSQu67MPS2fq2PtW
	 EaezbzJj5+G+hvyUvZ2/LRhzdQDO8KN5Cx+Eetv5GRpDbuLEuWedGVKXFZqy/dBN8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eX/jERbp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3100B606A32F
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 12:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eX/jERbp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379651F00893;
	Tue,  1 Dec 2026 12:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128881;
	bh=iw1lb2NE6moqmbqOMNpUeqrmawHAtc3dQZ02iqTIKfw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=eX/jERbp00Ak394sSZ4Lk4h5pxStL46KB5nsk13FAQLksRnb7YaBQ1J7fLhao/Lxz
	 IsKUt36tPWEqTnzoWYCjgpme62ukCohT8v+uGQrEzBlxlhQEDVsm6WeAKxSIC5rXs2
	 oIGKTu4XlIi59OMn9GoD69hVCgTsd23DCv/BMNKubAZyTJDR/5Ev3g2OloZl3YVxtK
	 tS4/h+zYG65ZP321s+rQ1bVey/hneJkKLOSIsGkgEBt0/c1Ab79XPD0bGm7Dhd5Qzk
	 Cvs3iAo+GubNUCsC09xxgDexSlSxyabvTl0q2UrcLvn9zAc1kzW0ERsHjQWhMPaSUW
	 w9zj6uhyXcE7g==
Date: Tue, 1 Dec 2026 13:41:19 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Aaron Ma <mapengyu@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    Nikolas Koesling <nikolas@koesling.info>, linux-input@vger.kernel.org
Subject: Re: [PATCH v2 1/3] HID: pulsar: keep battery online across RF
 standby
In-Reply-To: <20261124141315.6745-1-mapengyu@gmail.com>
Message-ID: <87sro4q9-8799-74o3-4p91-p0rop8nqpr48@xreary.bet>
References: <20261124141315.6745-1-mapengyu@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

I've applied the series to hid.git#for-7.5/pulsar, thanks.

-- 
Jiri Kosina
SUSE Labs

