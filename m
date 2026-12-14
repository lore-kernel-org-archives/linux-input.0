Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259940;
	b=muMxDbOkTYQEeq0YJ0eaI7ktIXpCsoZ5WL7RLXjVWU60MyzJygR1u4Usvs8hQWkN6T+5
	 eCzjs7j0iv9JnmO94mWaaqF7biBlstws1zYDWkAYZzsaN6Tey00CbqzfVfeaWTX+S4hXX
	 hXwNT+MNvHZYjWaB2Kr7LEKJsAVLcoE/go6Fw3lwIC43NnbIzVX1hTTa0195Cq5yTxD8H
	 ApefoRbSP8IFZvGx2s3BCGO9C4gOOkYc8voPITCOSKtz4qz2yvNXxcKvLxbytBEcVarx5
	 Kht+CCpTz/xHUfE99fQFVAVYILbD79zJGmNzWomXjnzYXEF+puG31Wd4L5kHgHzqBMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259940;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=W5qG8EpT9NNPd6tXsjL1kh2QsgzjV/DeP85QDNw/XTo=;
	b=tRoCAsuiZg69iTxLfo4ttGgv82PMR2hZxPndmDoUCIiFxbYDL/a+P0wxpAm2RGfi8lWp
	 23cDzlR3TX5WpqmuZg3CscVkc7umBBD/Gd66ttImT3Ait7DfbhH0Wr+aar+aEnDyYLbeu
	 VHwQWp12A7E72X+rvaQcthDs/dwgXXRMq5ipKA4mdrbUxZgqObKvTG5I2/Gy8HxsUq1Jy
	 8z2cfs8Xpa6aqe8vTbpMDrHFD1rkuu7uat60fbIBMEKqNASZXJf4Ljhlezts0LR+kxoB1
	 OuZXenlmqAnfDCm8cUbd+QP453blHRdTmrQWmK1EtvFp+ILt9LQrZ34R3QNHQGm1cZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ommer.net;
	spf=fail smtp.mailfrom=ommer.net;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=jFov1G30;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=dOM4auqg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DF0606A686;
	Mon, 14 Dec 2026 14:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23DF0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ommer.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=ommer.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=jFov1G30;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=dOM4auqg
ARC-Seal: i=1; a=rsa-sha256; t=1797259930; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=IEOZBlIbekS6siiMkFtOq3DD1yGfRhA0yNngoYlalX8OSpnJ0FIBd2mwLNROc5JzAF
    8OKIGZOt6pecLhQxzdP8jalQiKF7/HcSx21tYM0sg1/t5VvTA9Af3/2Y/442aI6LH4pe
    wml2Y8J9iqRuzax+tM0xAnAQ/HqE6lbah/7EpXe/IdOvQi40qzlSVDO0DKvnaPrQ4O17
    jFG9P5d8OaylnIEUmmZjwI6qZzo2Skq21+V+bYpevw3D3V1zvJr+q+EEIj6NMdTTEVM3
    4x2EZsmUxWelGB2HNeUSrVPQYO3U0MHt5d1mtLtz8Tk3F+ze9HpYkua2JE84h76FH2eT
    w4eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797259930;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=W5qG8EpT9NNPd6tXsjL1kh2QsgzjV/DeP85QDNw/XTo=;
    b=j6FV8BMAZDbiTWYr1o+KdGyyOEAxjJwWRaLL6YpEB4odcwd1FqkkeoNKF9S92L57Yi
    APNS84V1N3e6EE1gxQYzgzYJoBToHS116ARaaEnBde5MLHbCthg/HTcSAcF5qW9spBEn
    eOXrt09jSOffH4RsPg3SwN8IUgY4SsjSTKIV2pnM27foPLd0HFEljCenotAs+uFZTNtf
    MKiQ2Jk4ZBYkNXmKkHgQqK1sB/Bue3RjxduDV3LWnPup5VYMwcJZnBDkAV5Ddtmgu7sd
    AMOc8VcM+R2dCc1dBSRdvZPvSqlyp7hE7uyl31ywufsp2zZbHHMJA8k9IqonXGOBJttc
    oJhg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797259930;
    s=strato-dkim-0002; d=ommer.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=W5qG8EpT9NNPd6tXsjL1kh2QsgzjV/DeP85QDNw/XTo=;
    b=jFov1G307+76RlXMUmWqHwDl9XCfFXetrt7UC29zJxiVTUVy679vQKBgiFItjH5E57
    cF075QK2KB82aq3ukEZTRZu6169uBLRDBShZAvtKUu1fVMt4V1jWa+FBXxHaaqn+9LBu
    cnVxlg5qvsj5T3slXadSMcDcZ4pgP2hkYWr7BWTsdSpUlaI5dKwjNhLtOA/fPk6HyNdH
    It7qcX8/81dqrrflq36JDsNWaF1qu8iX3ihLnNpAOVFG2KobbAKvQFeG++RZ3avtyt8r
    3BWCvEi2N6IwVPXyEN9ABHmD9ZD6VwgUoRtVjOpPgD/L7b7zeTfILIlDjLmSPGJTVnqW
    ctZQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797259930;
    s=strato-dkim-0003; d=ommer.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=W5qG8EpT9NNPd6tXsjL1kh2QsgzjV/DeP85QDNw/XTo=;
    b=dOM4auqgIca+5E97JqfK01UUyuxevTnCta1UkJ8Q3XDjifW3bOVKFQ7YGlMZCWyJ5L
    whuXSSQivq3E48dtFgCg==
X-RZG-AUTH: ":JGkKZ0mIdPJLfj3rk5MOrv6kH/tvwFubxUqMvsWOyVXJkOABZnPqvKUss3I8QV91KLjBa47ZlsRjeCgMjo/lM7i3mRhdRA=="
Received: from localhost.localdomain
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id n2f42d2BEEqAPy6
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 14 Dec 2026 15:52:10 +0100 (CET)
From: Henri Ommer <henri@ommer.net>
To: dmitry.torokhov@gmail.com,
	job@noorman.info
Cc: Frank.Li@nxp.com,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Henri Ommer <henri@ommer.net>
Subject: [PATCH v4 0/3] input: Add Himax hx83102d touchscreen support
Date: Mon, 14 Dec 2026 15:52:04 +0100
Message-ID: <20261214145207.7626-1-henri@ommer.net>
X-Mailer: git-send-email 2.56.1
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
Content-Type: text/plain; charset="us-ascii"

Hi everyone,

this patch series adds a dt-binding and driver modifications to support
the Himax hx83102d touchscreen chip as well as Himax hx83 series
touchscreens without a reset GPIO. All is tested on the Samsung Galaxy
A20e (touchscreen devicetree support will be added soon)

Signed-off-by: Henri Ommer <henri@ommer.net>

Henri Ommer (3):
  dt-bindings: touchscreen: trivial-touch: Add hx83102d
  input: himax_hx83112b: Make reset optional
  input: himax_hx83112b: Add hx83102d support

 .../bindings/input/touchscreen/trivial-touch.yaml   |  2 ++
 drivers/input/touchscreen/himax_hx83112b.c          | 13 ++++++++++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

-- 
2.56.1

