Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074892;
	b=xj1rFemYYcC1G2um7nrK3NGBJBe22e9EoieVoIAxp/rWZkiUCFcZZschAiUyD+7KsGZR
	 beItWykZj+mjuJ3llBUZpTQSxYXTX4K+682iGCG1CV5lGTI5dJ+EVRa9DYZ6AKmbHinFZ
	 ma3XGsydg4SRP+geyAe24xSfRHNaTN568KoY5BrjdZq6AeH1Spp+HticC6501hqrrdiOa
	 KJvr0RKV0jzWr/M/NnnjuP1KO46BCWxtriBmDKzZJxQqmwUEqinJp5ZHWmXSDaOzM+CO1
	 0FglINc2THX3G6c4fmP9+ERH92QSescalsGKJ1tLiKMLD25q8wEZTVKixGXmLobRp1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074892;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=VnZjMMmwSx7ZFCG//M4Wxq88JV3n9fPisF0fF71qjEw=;
	b=2mpweGJ4sD5ZyvNI7fHqbK0YMQqR8PA11bO+wbOEo/8+f7j8dV2q9wHjZxfsoSntIrmG
	 gZ/a/vkO5H6BBanj+7ag59Mf/p32vh6dbwF86OdnNWRzjYMafb4Hg/lqOxAhe3PNQ2Bcr
	 FTgGaCXCmbYyzLY1CNAajds7intcDh8/PGARSiL677ZhHd6HX3ZJETDmaf3V+kJkB+QMX
	 6l2pQLz7cmJV1WLkd8h4ry6VbHvm8Y4Szoc4FdaeMt+lRW0+3p4JVDcnbFP7Fk903c/Bh
	 1xhHlnPgG+J9LtQVEB6KG+ohTrwPQT11xlGV4XRoEAI5uWbmZdAlkbjbPdapW+WahmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rcpassos.me;
	spf=pass smtp.mailfrom=rcpassos.me;
	dkim=pass header.d=rcpassos.me header.i=@rcpassos.me header.a=rsa-sha256 header.s=purelymail3 header.b=fEo1Jckd;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=kvSMX+t6;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDCE606A31A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 21:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rcpassos.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rcpassos.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rcpassos.me header.i=@rcpassos.me header.a=rsa-sha256 header.s=purelymail3 header.b=fEo1Jckd;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=kvSMX+t6
DKIM-Signature: a=rsa-sha256; b=fEo1JckdTOU4M8lsCZBiWoJDvQIdlz1j0MTLAwBbSGYDTY/rOmWoUy+lvLm3JtJD6llyk/gG7Ms8Cvp+eSnXmSJ/7x12D2Pn4iEbO+/+rAPuSwnS8/nLsSpBIA6vp6m4/5MKkqjKnuqwOiAujwY3lipQ4lEtZw/jId+jTAL2eeC3hmEPMFcCkzg6+7XD0cXR+8yd5rX63hFXAKyey/4vJTZVtU1Z6wxRkd8NzSEFmdunhV7dAbodjkhvlyYgRfDy3SpcO8qyEFN088MLsXQLLvKdDyupWpxHznGqBL4TqRlhJ6e5yhEu9CznTe5FV+T2sZPflK/gl+/3Y4PynFiqCQ==; s=purelymail3; d=rcpassos.me; v=1; bh=VnZjMMmwSx7ZFCG//M4Wxq88JV3n9fPisF0fF71qjEw=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=kvSMX+t6LOj2klH1z98HZiRb2Luh3CrsLCAIJcc26zi7kJnMMcNjJGEBcYk+sLT6NutMMAENUyaHF3qQU32VUAWV92k9Eh88iYUJhsp65dIQnv/OBb4C01ZQc/ur7CpzgKR65uUU7gGKQ58+NGX2gOZsZEh5/jRVSW854cLFZddUmZBiNTPhdk/OywvxDN3EO0NxN2LvLNCB7uWV+bAJPDszufWCMh855KSFl09T6WyWhaUYAf/14/MiLUJ+0zdJEixCGF65bIsRLTAQ6VO2veGZXzSJmwEjTBIygZq8YXRzmMpqBmnpDg+UO5uAIWSP01koP5C2Z7Ms2HbIHrnEVA==; s=purelymail3; d=purelymail.com; v=1; bh=VnZjMMmwSx7ZFCG//M4Wxq88JV3n9fPisF0fF71qjEw=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 45355:7809:null:purelymail
X-Pm-Original-To: linux-input@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 953343831;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 21:41:16 +0000 (UTC)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 18:41:56 -0300
Message-Id: <DN8VF5U5VQ92.G1DT2VAQDR48@rcpassos.me>
Subject: Re: [PATCH] HID: core, drivers: cleanup sysfs handlers
Cc: <linux-input@vger.kernel.org>
From: "Rafael Passos" <rafael@rcpassos.me>
To: "Dmitry Antipov" <dmantipov@yandex.ru>, "Benjamin Tissoires"
 <bentiss@kernel.org>, "Jiri Kosina" <jikos@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261026102727.128574-1-dmantipov@yandex.ru>
In-Reply-To: <20261026102727.128574-1-dmantipov@yandex.ru>

Hi,

I tested the part of this patch that touches the wiimote driver.
It works correctly.
I checked, a few sysfs entries (like the "extension"), and it's OK.

Tested-By: Rafael Passos <rafael@rcpassos.me>
