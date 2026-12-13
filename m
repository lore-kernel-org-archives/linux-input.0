Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150703;
	b=e7FUIiqguN81cSc0SQb3atpmoZBA/+f88hmYWl/YLSY52jOUsNnHWns7nfMGwyRyn3u2
	 6Kpy1LMFgmse28MTzUkb1Z+nAEy6GOZjfPBP4JBvv79xGPrk79wGZoLmt4ZGtL9tnWYLD
	 GJIO7amZn7V8hgmYkactStXo8sLV8Hg+93imnuAsC/VDUQL385oXyu5fVPmtk5ayZ/xKG
	 5GfBGKA40wqkRZxA1Z/td20rEftVJz96RyrzRHns9OBp84t8PbVK1R+aigosOAn+Mqv4G
	 4cAla9CByQSAwSYPkpeX5bEIP0kwqLEjWLIRUvHIyuvC9sE/ivD27/MOjBrINy0+wIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=o5YQKvYSX8ZIZnLnPrWKJwLMBQy8jB0MtyZvq/R1tW4=;
	b=diVFHUcJLCFBklDipl5rrnWgBWyCA6DbwwHCMCTVeaGIwhs0WtpAOB3ub4CesPAPCdTm
	 A/OT5EcQBVRFC4SEexSLD8aQOoVoY0wtOtK03VmJuipME6+7zLgBnWI8aaZlLjhX5r/D9
	 gJWGkbC+cd8cAlCF+0Gs/YrgbVyzTZ579nLkssUjOpczWJLEXkhcje5S4zEO1hALeyCeA
	 lkEXvt4B/fu2AX1VpjXdxqJ39xNPLWkdBWjoG78AKgeC4gk4G2UTZgp6/paKnvE063Xtv
	 m0bmUeFLvHqUL+5kU0qU15WJQ2CrISgxlwJslJiTy3Rw5ca8qe+hNp9kjSouqJ2Y4bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdkDYc0c;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10899606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 08:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10899606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdkDYc0c
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2680728e87.1
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 00:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150701; x=1797755501; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5YQKvYSX8ZIZnLnPrWKJwLMBQy8jB0MtyZvq/R1tW4=;
        b=PdkDYc0ckakVUfvxMbhKUZW56m4kYM7+yzdxEu4liujW29QoIciOKGA10FPWQrsOVg
         yeQFD2o3BIWXGpWK3Gzm0USExH3UBzMBmzAJ+3qjSOWdruLz+2GCbcvydCJvEglQDTWh
         GdOD39M35vbUPWYYhO+RlzW1/oy43X/ea4MuL6KvsihBBwv6+R9QKIeLqVjIJGim3Vot
         S8iU4sUef+oCJ5h/O4psDh1H+dlnit7kbpb5daveGwhFwaxD1v1XuzOzPqY43zRktWVO
         8fn7Cc9nLy6r+2RjtvO42x3+z6QM9Mhpcc17ulP+QSfz2tnAvnxZyhPJDcuUt8uQgsjc
         UJ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150701; x=1797755501;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5YQKvYSX8ZIZnLnPrWKJwLMBQy8jB0MtyZvq/R1tW4=;
        b=23UGUe+l9AM78nYXTpOacxssz0LOt9hFJBI5WX4+lL0RH/0XqUMH6PTlUz+Xs85PTN
         tpbnmQib6Fr28xEc+IBKyhIKQb/gF1I+W4st2qlv9b9JFnltx90bImPq2Y773UgWdkT3
         giWMJabrTkCR2XuMcPj0PT4WUz963FtCUdAEDmmhmG5UpMlMLazkhVPx3E9rgFujs7kO
         zuRVgpEpXAdbU02CfIOwBRmHhAFXL1TFK3crqv9YAFfvdrLdM/A4gDAiIUdRgNZz5HEp
         UloU+Jh+FVVlrqSlMy4Df2MCwqOmTMgawZzdjDUX+LGfnPdHaOGFXbaU/J8+lWqtlfZ5
         /3uQ==
X-Gm-Message-State: AB4q+uFB1t624rPXxVQ2/sqLiwUh8W5dIYox7MRavp9i2gWDrqJOQJiA
	3vhj0aA6vNqhFzZFPRyV5Hv8XoUUY+YWiN4wnO+ulUKputwdvOC7h57k
X-Gm-Gg: AZFdTZcge0dX4mQIkPD7/45A+uLXW9EVw1Y5h7nXT/bru9FbAbLUCVrwGNCM6rKZUym
	Satk9p2sN2eE251Ut1kJEDPyWMzezCqokYJYhJsk21bore14F8+2+B0csdMMjJxbovxhKCR6ieg
	LKuE53P4PO4JHJ6Vhif4YgoHHsIHJjDbhcqf3nue/h6Ww6m+UrEzksOiWZ6DKCtw9q1ejetEde2
	4SxciKKsMo928VbmqH8Wwmag9VoUUWFhotmxVTF33scGLmnzI13eKBhL55Z5AKUl7ly3eVReOyo
	Wt7mXcxwUBm3JYrDm17ufWB1PQKb37ypy6rQNA8jgCj/JcHcJiqBItVV4Fww8g8se0WPRJk/JwP
	BBs1vsv0wEESj5SSID8ggID7sHVmLjwDQ8R8BwWpU/0ZeuLxEKMKsXAJuVRG2kTJd0aVcwF4XM7
	YAe4JQ+qwltPaUzePv5QJtGwo4o8j45F3t8pP8kwyPZlyx63Y0ycmUpeM/l3tcaBN4xDYD6aeX0
	xw5IggJcYyyb2muR9KFpZhuAF58GknQ9V98De7dIevvH5uKC1DSU8jvWfUZnPNhH7CLrKxfJsV3
	2N9IyTa6VDL/HXfFbQd+C0BF5paED4JZFROdRagsLLgrnKl6VM7vC8c=
X-Received: by 2002:a05:6512:3b24:b0:5c3:a0af:b1cd with SMTP id 2adb3069b0e04-5c5189a7972mr659828e87.44.1797150701140;
        Sun, 13 Dec 2026 00:31:41 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd1bbasm549178e87.61.2026.12.13.00.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:31:40 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: sx8654 - ignore incomplete SX8650 coordinate pairs
In-Reply-To: <179610455108.3.15606708745723347564.sx8650-coordinate-pairs@gmail.com>
References: <179610455108.3.15606708745723347564.sx8650-coordinate-pairs@gmail.com>
Date: Sun, 13 Dec 2026 11:30:39 +0300
Message-ID: <179715063902.5.8693489478345976863.sx8650-coordinate-fixes@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Dmitry,

I reproduced the incomplete-sample issue using a simulated SX8650 in
a Linux guest. With a valid X and an invalid Y (0xffff), the driver
reported a press. With this patch it skipped the sample and reported
the next complete pair normally.

I checked the history and confirmed the Fixes tag suggested in review.
Could you please add it when applying the patch?

Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")

Thanks,
Fil
