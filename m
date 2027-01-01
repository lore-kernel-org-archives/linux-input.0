Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820405;
	b=BK7wBr+F+PlyNhQIYuXGXIevgYiS5GlwZrG37GQ/XRqW8OPX+0HiNy1D8G6C/jhPIhEJ
	 fLAFtA9mj+Jmgl4Knj6GbUfTFc0bN6OC37sFaAsNPmE51Ja9bF1Jr4lLQOXEkt0sFyoGj
	 UJm6QHEc82N9OfEFrR5fTLviUeKA+pUpjAIosN3zDsZkG9NgfMar7fhMlUW22dDF51Ej6
	 BfRWsCNH1vZzevnC+bqgLAQSMhQk+BF+69aXqbHW/6ykqtiNj7+kvo99ZwAfKzNeJH8pl
	 ApslF/V3uCBbTWxgEwCH80Mg+bi6DTceqNshU1esEJYpLD19P3/rg26dD4zQtRR0X5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
	b=jsFICgWB0h7Zsl/XRWGylRo1CtX8UUDga5a8nq28N6UgKVnPd5Q335bgeS8XNuCZBSOi
	 Zp19vOmiP9JcB9gQ6g6n9zNofTi2p0vOUUQk3Jo1+GrjBXIv/Z/1AzzcW6R5H1JWvN3zm
	 0aP6AJXokLrNCRvHW8vMmb8HxWAYxPTLfSgpyPglJn5kYtMr1YF7h4DDWy/BRJDmZNcLj
	 sK5mFfKZLMzWT4gbHaBmF/0qtbcCqqhGk19X7bLz2Gy3XJKgWnzHQHxejkyRC9ATmHeys
	 G3iO9c3JQxSp2KDgPE6cBTUX5dSmViuCGL3VHWV2xxlHt2XWS2xDAf0F+R9jMvRBtrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xdm1JHKI;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDA5606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 16:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xdm1JHKI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so80160545e9.1
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 08:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820403; x=1799425203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
        b=Xdm1JHKILjXgP3KwacrfYCORqy13iRWyC8xacNo4W8N46d7JqAuspewAKXM62FuWSQ
         f4Li//RRnDsrxxutxmRpeQqWVSOPO+VVNXUuKl8vTOQLvhct+0zP4vmfG7DmPsliXW/P
         cOiqG9MlF++CZgOsI1d6aoUa7TdXJzN8IfHz2hzRZN09LicDH7K7JGu805PGRNRzMIw+
         aKbL9lR/h1mcpSklEC8SeQ3HZScJPwol5vl/ICWXfx+9EjBwqyRw6pK5Q4hbKtMqXn1n
         JCXmwvV1ugSocShMfaE3r9LvE0UZYmS/bKRh5mLFFrn6NSZMY2VOkL6qBKdrl4vHc+1d
         S9FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820403; x=1799425203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCISMyZCDBK+6NgOJ6WFXCaRPJOtM2SEBrWjXKO0hws=;
        b=M3/OURAm4tlEu7hgS5YFHRU9cYU0Ywazab+1+KbL7ULivqCamsRUqWT55p2CONupKG
         cvmn67OPMQAAN6X4dUNS/+stAJkonRSl84CaIYhiepgkHczXJgpVYNeJI6xZRJ8CFeOs
         0yjC3ehW1cxlE6RovWKeGTYk4z7lisq0EIwn4GKPjktVI4lORub6PM4u0YOjL4MTfeDU
         GatPudc2lBCV1m6zstsI7DF+WlE5cMnXNHPJJ5kZM8XU3XevS59qpypmHupc30gV+M/F
         ftRcI3wJd8zi25lCMSGB5DFkuA8wo1VOb/Q5b2alIJ8v+j99Fq/oko3IxRXGuxkCPj72
         kZhA==
X-Forwarded-Encrypted: i=1; AL+hErGnEYqQPURfuiYno7S7W00350PEO6M2bLI8eDFjiOIfOIt5nV70ITwIAbuIZ2xllUO/mDKwqVPup+klMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSrC5mDzjUcRp2U3RGSEBy9jVtz7L9T4VzIOe50/YiYvqau2mu
	98TAAUdPf4gcv2cPOiK7M7r3zK61FTRi4TEQGL6NkGwfVpcQsirDaV5+
X-Gm-Gg: AZFdTZfNeWRe7mknRbp5TSa1ooETMrsmr6Xf96jmszP42vT4RRIpazFIkQWguim9bNh
	Rp1eAs0BEgoAC4pKtQSNQJ7At+qUKwvWY1lT3QPU9F2VZvE85Zae0lmqg8rSLJxgc3PHcYPbOXu
	IThCJTCQo5UfdA200HfrPEpmn9RI53/Ua97/sZCE0vwEswaMYIWRuX6uMwltwwuLIwOj9JRx1w/
	3+SxnDezVDD3VX2rJ3riGywuUmWL1M2GNRCrcoVYoFKRuRLrm4UkUkdEWkMFvdkFA4AUBi+pXZ6
	uXJ4XvaQtfOOZ3XiiB3FXBGjPeAExsx1QpSS7ZUI7zIjDqh5fn0V+ZtY0T4xGyDqLWQy5XbyOsB
	9NaBw/eY+KtKE/PoVUloIs2s37zyfrMT1cqVdFQj0hVMbdLROkWQ9U3bzN2J72j/RVw5KbIQjuy
	5ClJo8ScioJMxxxE01tT5oRHjAUcggUGVfx5OtZNh/1Okwj5qz1w+xD/AzTi+Wv36FSzYAM3/6U
	KDt/2peA0yIvZVigOn3VhT7g8S9VI8rXvlOwVQDTM29YudKaR88tmy/W4kIJH6mo8G3sk+uWPO8
	xbZ6M15EsTYRc0MiCwd4ve78lymApMWlikdHa+wJQDeN07RcZ0SvXgoOVbmJPO04L5SsrMDUZ2j
	aTQLdbviHItJpqkyZRH1ecK3Tp+A=
X-Received: by 2002:a05:600c:1381:b0:4bf:3357:2eef with SMTP id 5b1f17b1804b1-4bf335730e7mr266583285e9.33.1798820403146;
        Fri, 01 Jan 2027 08:20:03 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm57809595f8f.39.2027.01.01.08.20.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:20:01 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v6 1/3] HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
Date: Fri,  1 Jan 2027 17:19:54 +0100
Message-ID: <20270101161956.110928-2-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101161956.110928-1-dmitriy.geels@gmail.com>
References: <20270101161956.110928-1-dmitriy.geels@gmail.com>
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

Use 25.4 mm per inch and round the result instead of truncating an
approximation. For a touchpad reporting 252 dpi, this gives 10 units
per mm instead of 9 and avoids overstating its physical dimensions.

This is an AI-assisted patch.

Signed-off-by: Dmitriy Geels <dmitriy.geels@gmail.com>
---
 drivers/hid/hid-logitech-hidpp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 573ba7055a0c..545faf334bb3 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2311,8 +2311,8 @@ static int hidpp_touchpad_get_raw_info(struct hidpp_device *hidpp,
 	raw_info->area_range = params[5];
 	raw_info->maxcontacts = params[7];
 	raw_info->origin = params[8];
-	/* res is given in unit per inch */
-	raw_info->res = get_unaligned_be16(&params[13]) * 2 / 51;
+	/* Convert dots per inch to the nearest integer units per mm. */
+	raw_info->res = DIV_ROUND_CLOSEST(get_unaligned_be16(&params[13]) * 10, 254);
 
 	return ret;
 }
-- 
2.98.0

