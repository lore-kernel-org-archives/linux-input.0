Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154973;
	b=QQThq/6HyAuy+2F4BhcjUxXs5uzdejtq6U19P2j6NrjxzMHrQ0+AZ4lvbJ9g9sJRZwcS
	 S29qp4NlD9PVfBqcYPQCK9FOO2ajKIzgY40h37PAXbOV3H3J+oXSxHhKb+hkAH/HDR3qP
	 tow957+sPEbz5PEcAwZWJOjgsj7Oqoftb5cOJaUmgNHn3UfDJxMWhcrYKLSMU9O3fSpX7
	 D8S0bb6Q6mKOfqk46GSzDuGcdYO6lYFC/IX8t1VY9rmMHA2IjTcgsYX6JdyofD3R0sMax
	 zilVAWhzxxbRc9GRPF8wVvuaO8Ttl8A9rjsiVkLX8XaD6xkjs9V1YgKQhJIWHz369hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154973;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=JXM6GW2tylMeOJ5+J3vCmtbEJy/iQ4n77Xzf4ULKx3g=;
	b=A59m7gJHGmDTHOhA7JxDJ90Yb5dDnZPL+ut8mHo8wxB1mxKcL5dpfwP4U03QxTJ5mgeD
	 bX/MEDcdxA+sLwg01HlghmrV8QRLJuEcF9hvO4NaUJJV7w+Blx/GY1lFPTcSPLQra/spT
	 URC+xpVyiFJ7FFfwbuX6RqCwvEWivXrmz2fOWApPMkIQ4GNE8R6i2XdebvcZQs8DQP1ju
	 r7dp1OC0soEaLQuXSlvh/vx60TmjAlEz2CBzQc0rDfvNhhQ3hEU1qpsjnc3XniedM4YJc
	 JAtbxjbzqrlD2ItMl8fQ4B82cN/VlsbiUrXPQTa8VasQRdW9A+HSBbVV9EQKgr6MSEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ommer.net;
	spf=fail smtp.mailfrom=ommer.net;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=h7T3zKZS;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ikzf1OJN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.20
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC00606A329;
	Tue,  1 Dec 2026 19:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC00606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ommer.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=ommer.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=h7T3zKZS;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ikzf1OJN
ARC-Seal: i=1; a=rsa-sha256; t=1796154964; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=JwdZN0AMdqSa5P6rHrEI5NqyzKEBOjnZpgRRaxTANrgmDcgtNhBrIqWW4CaQFFT052
    IakvGBvTsvke6QAl3/EEUBcye3pT/o09VmNlT+V/jpAMwEcHbcWatSU9VZbYozWq+syA
    MfgLCsyQS1bXlbADd8cmz2MT7ZwaaqPlzxYfXRyVSAUjBdx4yV//qQ/QD2KocrBpm90/
    llK9b95QkDvITaNZkuEvfY89Zfs4uE+rhE4xlRHqT75PYhTcwKlURR04ivsa2VGgunV7
    iaBxf+kP9xYuBoKo+32NHtBVlwcphQ9c1I2unehieebAd+SPTmCy7V+4U4QgirGyfZWa
    OgTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796154964;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=JXM6GW2tylMeOJ5+J3vCmtbEJy/iQ4n77Xzf4ULKx3g=;
    b=ntDbnaeL4cx8EdXwoihbELzIKmEsG4T+12Y/g+cH2pM2YNWTOQhTf/9SuJGwa7v4j0
    T3WM/SNJmkDdq0upSL3A7z1Oa5tXdSx2nBgxCHJ1ga39WGnohWdn6eWEpPxqnjz+bJtM
    N6JHhKzq7j0fQLwfr1cBOTBmcilx/jgGP9RRICLPOtL2qgSG4spkPGzQMhq8INTEt7/y
    rycj8Bx06WB7hQRB+IuM/mi9L2+UIfmkhiXK3chV/glMrbVY5UOio8hlNZqfibeVpU+x
    cy2+04txpPRMBFRh2DwdCcF6/d3zq+3ptFqFKH9o/uxSKb8lFqnKfsznfrbwp/rTbWB3
    kZLw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796154964;
    s=strato-dkim-0002; d=ommer.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=JXM6GW2tylMeOJ5+J3vCmtbEJy/iQ4n77Xzf4ULKx3g=;
    b=h7T3zKZSeAp5rnffl1VUZ9wcPQReH0z1a+GjsKo/3H3amkkbohTcSUq00+rkgH9Esg
    uEJVUuu13aJTI3IMKFGOfRN+9iNrU+i9Ns09X4192F1cuTm0WeM+Gxi57bXEn01IVsB7
    mmEpexGsds6GvHF4WQPNc+sz5Ls1nPo98ONH/dbt6S+BL5Bq+7xSsc1enOh00gtSZfC4
    jowBNjs0tq1WqcMLm3BWCVVirUT7NCQWiO85h9Psli61iRbRE+g0ZNGOtH3DgZd31Qg/
    oHOGg4hqHvAtCO7mS9iH9zY0MxTDx1I9+zJW5p5f32XPcF4VnuYUsPtu9srXuunulKn/
    AUfg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796154964;
    s=strato-dkim-0003; d=ommer.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=JXM6GW2tylMeOJ5+J3vCmtbEJy/iQ4n77Xzf4ULKx3g=;
    b=ikzf1OJNQw7O2bRPYpW0E7f5cJ1kulmBvLXTJIfwgS02NFBnf8nFd1dQR0lX6fZc76
    d44kDT/ujp84969fmHBQ==
X-RZG-AUTH: ":JGkKZ0mIdPJLfj3rk5MOrv6kH/tvwFubxUqMvsWOyVXJkOABZnPqvKUss3I8QV9//kfQE5VLxMckDxwqiLux7W/wELqRLQ=="
Received: from localhost.localdomain
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id n2f42d2B1Ju4ZmX
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 20:56:04 +0100 (CET)
From: Henri Ommer <henri@ommer.net>
To: dmitry.torokhov@gmail.com,
	job@noorman.info
Cc: Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Henri Ommer <henri@ommer.net>
Subject: [PATCH v3 0/3] Add himax hx83102d touchscreen support
Date: Tue,  1 Dec 2026 20:54:53 +0100
Message-ID: <20261201195456.12571-1-henri@ommer.net>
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

this patch series adds bindings and driver modifications to support the himax hx83102d
touchscreen used for example in the Samsung Galaxy A20e and Motorola moto
e7 plus. Also adds support for himax touchscreens without a reset GPIO.

Tested on: Samsung Galaxy A20e

Signed-off-by: Henri Ommer <henri@ommer.net>

Henri Ommer (3):
  input: himax_hx83112b: Make reset optional
  input: himax_hx83112b: Add hx83102d support
  dt-bindings: touchscreen: trivial-touch: Add hx83102d

 .../input/touchscreen/trivial-touch.yaml        |  4 ++--
 drivers/input/touchscreen/himax_hx83112b.c      | 17 ++++++++++++++++-
 2 files changed, 18 insertions(+), 3 deletions(-)

-- 
Best regards,

Henri

