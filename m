Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307299;
	b=rT2IamWSuOfuK6/4QJeHC9ZRfgx70P2X57zjtaBGNCWpZFrkiYdurEnr+kshs+VvfTOQ
	 sQLkmi8T9AFOkuqbSNMkiTLmdaOg7aOy/JCjSjAONtNstK73b6yuhEsD3DcaxXH5hfUaL
	 8xYbuFHynkzf4SaZpxgDx8UCZMXDjL1wVcRUoU+QC85j7Rc9uyK4y8Hv02dQrp7hMRrEO
	 NXY279oMYOzdgr/i8XY6ABwHSSzpfccug06HBkgJLa+8jdd10plIW3pkPxjGlYvkZVB3U
	 DqMZqeRa4p7LtoT9EgvWjnJpSHPjD9bJuZbv/+DvF8CqIJnnc1Et/VKtymnG6kQMDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9GqQJ17sHZMvr3ddfm630bwBtxEVeyoc40gUZn1uc4I=;
	b=LwO/9hXFYa7d4QjiWfd0VWrSKrvINQ2v/EokomCvdDQSHUOHACULsGKMvv67zvkod+cI
	 gU67GJ8Sq+EO2cgG/Bes9AtQbLRdiVzkCxqWMlQ402Y70MBKyzS6fqRgTH8oGiaeLsqLL
	 Tv+Hb5GdbpiXPcyx809lYBWuKe5/ytxwd7oOCs9Z+xBtIZ25gms8oJvo9srYmH/VSWH+G
	 pwuCyFbmDh9dUZDTzUZ49gGBmxhzEP+03gjJr140EKd8x7tYo9s5t5uJ+M0Hw3VHe8IzT
	 zu42YovwBnR/zpXuhAstOSiW/tICB8h3VhV9SfRMn73IrHgcnJOLqFFxHRHA8xPmH4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ4H0HeF;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB05606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 17:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJ4H0HeF
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1638356f8f.3
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 09:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307297; x=1798912097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9GqQJ17sHZMvr3ddfm630bwBtxEVeyoc40gUZn1uc4I=;
        b=fJ4H0HeFwJ97G77syk2DFffrLyqt7sXlWo4PqiNgOcrorvzRvaTlXPgP2z8FM6tk15
         rKRrz30LJdX1TOx93utYOXNJEeHEsvdAbaIlVMCDP1OqwMDYwBm0mClrGJbHbEq9VXH7
         XC4vFGjj/auVDEodiXDYqjXvp96adLmlFaQKQDueEAOXuGLJnaAR6CTm/FHH1SrcWgpE
         pKhKOTySIsW1Fk2JrKkJIHqhAuZvb1fSqD0FkLEnAAu3zrmOQ+g5ZuwvXWqptWauYDaO
         a5UiRodeEAdD6WS0B1CYeCwhC7To0KDDjwZ/Ild3C4VRhS4OrjSVb3but0koBMy6839s
         xBkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307297; x=1798912097;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GqQJ17sHZMvr3ddfm630bwBtxEVeyoc40gUZn1uc4I=;
        b=FNO4DEhTcAyhllMf2l4JsnTsckj5lgzLfD2vFDSuTYSDZIenRQ0ywA1y59R5XUwYir
         jQgvqcA4TBALu5ieK+jTq/XvquLcBP7fBwD9wQarGxQPQvkVnjMJCkwu985CnwVlkkCQ
         bxtFf0x2mQpCCVsLuY/A+nfb2LyhHt27JkzkI5rfkwNBJWdHk5JvdWwZaA0lDvepg4kc
         JjauMJkFCp2Ard9skpbXt7A3VkgxtvjbtIxB6URWpHTjTOWCELN5AKpy208Mqh1PgV+l
         4jgbjPm0CJsIhF6iHCJP7PMHQQRJPI+O9b2o6xQwpZQV/WYNYF/d/hy5g/kwmeQXm5X9
         crrQ==
X-Forwarded-Encrypted: i=1; AL+hErFcyycXKXOMSLpmnM9Hp7T9du1p1H2734mZjp9QksTI6YVEkEZdDWJY/jmNNkvnJL0fkz52334ABKKrJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkU1z6ASJFlkp8QOLg5JkzNW3YrZOxFE3QGRYZsHWbsvpa5OTb
	JDUiBzyyua1HnAdH7cBUXbXp5d+21oiYy9I/qFZjUyEgWD/yW+3o02XL
X-Gm-Gg: AZFdTZfaXLw9VPOZsCFLmnkaZc+n/5/OBikbd8xLn+C+nXLrIiclnh7gnYINWm6UZOJ
	lnWfn7k+5qhEq4FNNkcnnGGnic9apQmRhQfU5Iq0MO5zMDwgkRux223uOt2KeMtZTCPFW5KzTDZ
	El+dbeOLi+sevtrK4E+DmPqKnDbd87uabJN5GtyEAoIryKLvO6DQB7iC1O7u5F4Ff9Wu3YSDCWv
	V3MlYPh3Tbgf86eQhwzhnDihoWdx16RJqGkOem/Jce4CMmZhKrhZRXr9ZeCNBxL2J/jLwJYNnf+
	XDlHVA+1MtMTfjHSVrNlJOa41rHpPSZCmw6/73RaoOWIbCquOqV3yevHfbBx4qH7JO+vTl3C0+c
	AJuUjEIZuYFd1ER+Es+dhdAEFn2Kd9GiBWiN2Oyb7AjrJAz6IOtgCWGUfaQSSIUkXERmvv6u/v+
	yWbSZee54IWWotDpgE9JcWN6gc951Zu39aR0L7U7CkbBOOOpSFViUSwkJ7Y5cW+ABFyW/EzBi1b
	2FSOYHy6cY/QnJGsCxSrTT1zh9NaGh77OE8RBKuqrqbwUxCW3jW4vK8q9JrbqkQtUr8Ixc4O6hI
	TwltNdHa2YvRpy9Z9bEYtWVvdOZ6oy4Xay4eDe/m902mzuv01NM5HLkFUWs/2p403UUefXl+lNN
	ymPPIoKt5c5PKmcM=
X-Received: by 2002:a05:6000:250e:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4f00dbfdb24mr24961516f8f.19.1798307297199;
        Sat, 26 Dec 2026 09:48:17 -0800 (PST)
Received: from mbp16.tendawifi.com (cm-93-156-217-70.telecable.es. [93.156.217.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm43351206f8f.1.2026.12.26.09.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:48:16 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: srinivas.pandruvada@linux.intel.com
Cc: jic23@kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] iio: hid-sensors: Apply the unit exponent to the report interval
Date: Sat, 26 Dec 2026 18:47:49 +0100
Message-ID: <20261226174749.162652-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <97995242e82b7b3d2843bd4d8ded19426816b765.camel@linux.intel.com>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-3-igallaecus@gmail.com> <97995242e82b7b3d2843bd4d8ded19426816b765.camel@linux.intel.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026 10:16:49 -0800, Srinivas Pandruvada wrote:
> Suggestion: Use check_mul_overflow() (from <linux/overflow.h>) and
> return S32_MAX on overflow.

Good catch, I'll do that in v2. The wrapped product happens to always be
above S32_MAX, so the result is still right today, but the code
shouldn't rely on that.

> Please check this path if there is any side effect.

You're right again. From a quick look, it seems there could be some side
effects: the limit is saved from a readback, so it could be lost or stale
on resume, and it's no longer applied for unknown units or exponents
above 0. In v2 hid_sensor_limit_poll_value() will write and save it
itself again, as it did before this patch.

I'll return -EINVAL from the sensor hub in patch 1 too, as you suggested.
No hurry with the rest, I'll wait for your review before sending v2.

Thanks for the careful review, and happy holidays,
Ignacio
