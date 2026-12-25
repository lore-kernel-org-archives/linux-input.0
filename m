Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217346;
	b=r2Tq2BuQBbWuzsqykmtjpR269F2V/L8IhxaNKRQma5HdDcLVWWtslHpq83IJvkZzSoUF
	 PqqNdk2iUk8Rt9MOwzy5iX5cm8tTZXuklGJ/S36QNpconivbx0hsu/Q51gmAP2IX13mHa
	 YFTdk/lmRIWHAJ25OdPYM5eRL4tTUgfVFgToxOwnVS1Sbyimv2DL1sSAfHz9bdnZAzr1c
	 GX7IHPcLVVlSUMsLqtGO7Rpy9qW+Vm7RDtmuS91Y3D2+9iIF2PKLblQUiVwkeuODthVjw
	 vOQohrw8IrBZOE4nsFp4OpZgu8dx4mWOrH8Y3sqP9Y1ZnRGoZj6AbFXWTGBocUNm0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MEzA9+zqioXBFnhKzTsVqzBNAfqrZmOLdVJKfyXR2RQ=;
	b=1W2zkop2sWM+QcRurHnivbLtL9s1OK1QxohUC6n5YCjP8cFW6s1fVYRdroyXa7vMRMCz
	 gd99NP8iTzXO6oCIZql4RwRLxvzytUswtM7fZvWMRYFbKbf3SnoEuP7PhnxToGZdC3xV6
	 zui9Jzq9ZvptG24sOdoZuqQhSNqHfYNtq6ZFL5qPR6LLa6kCf/IgHBgFeJO3D4HTUpJxJ
	 c+xWRxNOiMf98MWhAT+VkQ9Mpd1CkXQWBnz6y7TwKY5A+b9+bjRkrJHSDK9s0vNgGJpt+
	 OqIo+CNQ2z1Wb8MDbLENmVYZgYjWhir3OyEtWtHov9leLzuiiEYJmqGegbWfefsgJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs5qofF+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8F0606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 16:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs5qofF+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so2272443f8f.1
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 08:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217344; x=1798822144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MEzA9+zqioXBFnhKzTsVqzBNAfqrZmOLdVJKfyXR2RQ=;
        b=Hs5qofF+vhGhrOXJeCTS7d+akUpnT0OL3Tmx7xhIvHWRx737wTqaBX1oKALWA0EbrN
         UgArkwKh/1YRxynXZeKCL27+Wmh0L3bjnfY4EDQPNAJs2y+ZYrogbsc/tZ/O/0l6Ng0S
         A3j9NP6wCfhS+uzu3Qdm0IC6POgLSMLS2OCp4LO2V6iChUW85Vk/+hzYzYpdqcFniaBF
         Jp1TfcsTbJGWWfSxyOr6/FKfEgpvHYjMvOugF9nufq+YXZ0f5vp83aNYHzpAUPBVypUE
         3NQzmf24w0IUdMurZb8CTdM1lzELpFCKEG0vBn/apHc5WHtOQoAgYw/43N+VOr3/sZ2i
         s1aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217344; x=1798822144;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEzA9+zqioXBFnhKzTsVqzBNAfqrZmOLdVJKfyXR2RQ=;
        b=YT+gY723vo4V3XHYRjQkMnFenoV+sPdOqGYXN4r2+FnIewSYjnGS1zPS6LPRGJW6JW
         dJnkRt1P79K7XPpYvW4FfDEc96LB7tbB5auRmMy0v1Z9guAc1PgJ4wDHI9DyQE8ePXNs
         wgLeZ0vnI3IvEd8ck87dchzh59zv992jxt7VW0OlHvkj2ESOEa1dKqn1NylvwyIT2hfp
         odsz61cMeZICgFJoXg1xhOcJ2yWCLpMpIwwYRKJhboxWezac0D9TSa+033XhEecJPIFg
         MMM1ztKu2bUyT45CxkG2nYLtIjlP50rSytMMF4F9KFaSvc44WEzGKHyXt+eW8Qv6+9v3
         HBQA==
X-Forwarded-Encrypted: i=1; AL+hErHNs9/20t7h138hyLkt5O71Kk/N0YwJUjuC2/Fyr/CEGQjbuy65BF9sj4EarGhqX1pSNINNPMd0hJJjMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG82+kjJsShlGNi7X6Kauva2lfv5nBPu3Xg0yAwGYN7YhuE3y6U
	IkJ943PruZEz579ihSB4pXS57IcrMC5CPr3yHP3fAw7llnsyFs5/V8AM
X-Gm-Gg: AZFdTZe9mp+z6Ujd4mYtBVrV1+MwWrHK5XlJvlrA4ghl3sHTJFQnTl1kHlij/zKHt2u
	bw9EOUGvI3UB7zM4nOODUaI1K3Qpf1YYbFGv2IHXDL/LNkvhd7g8OV9Wr6XHvgtQcEEvG1gxgeM
	JkOKhXQe3ayIfKy8LYVrfpAYxMZGqPg0sNAd8YurbIVp6xtL2gDmLYOcMIKPHU6T1zOygPN+MwV
	sddSX++KFO0/MQ8brmCwDn4hbb6duSBSnjPk3mNqfIJBDbkdwrGGBxrRF6tZ9LVs2JKbiN4G10W
	Abm8r2a34JUCPemydbFCPRzhUxPHCWEqD+OvOj5qLy9JQgHPBwyGqPllR79FoTKYfjiTv13Etp3
	JochIWH6V5K4rtkmfZ7E4eDsUjy1wyIj2FC04yWZlDo0lcWm8gmvwRiKOSLQK7g4k71yED7zh5s
	IuXqKZo6Vfe7uzBR0OKmjt9VKRa2OuJjyKthv8eqf87Bo8h5Yedz//OsGD2K+oNZ5m0vPz3PER8
	KCNpkfOKMA90ifYcmj43vNneG9HBx1aYiaNQeQh6/9T9JN/9d29e50LXXSBwaIosBbBQmSptAGp
	JC2lN6e8YX+jGTC7QMUfT3Ma1KIGAFgOlScDCjJcVa8SwY7xNlVlGJJWtrkJCDTAWx+8+UtVfUJ
	dw5FYVtA6CkETiHc=
X-Received: by 2002:a05:6000:186f:b0:4f1:492d:25e2 with SMTP id ffacd0b85a97d-4f1492d286amr15250763f8f.12.1798217344138;
        Fri, 25 Dec 2026 08:49:04 -0800 (PST)
Received: from mbp16.tendawifi.com (cm-93-156-217-70.telecable.es. [93.156.217.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm22874997f8f.7.2026.12.25.08.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:49:03 -0800 (PST)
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
Subject: Re: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that don't fit in the field
Date: Fri, 25 Dec 2026 17:48:30 +0100
Message-ID: <20261225164830.45959-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3a22302a30f76ea9f03fc8b9098f332539c6cfe4.camel@linux.intel.com>
References: <20261222094123.30757-1-igallaecus@gmail.com> <20261222094123.30757-2-igallaecus@gmail.com> <3a22302a30f76ea9f03fc8b9098f332539c6cfe4.camel@linux.intel.com>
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

On Fri, 25 Dec 2026 05:53:01 -0800, Srinivas Pandruvada wrote:
> Better to add
> include <linux/bits.h>

Will do in v2.

> The return error value can be consistent in both cases (-EINVAL)
> instead of -1 and -EINVAL.

Totally agree. The -1 comes from hid_set_field(), which returns it for
all its errors, so I would rather change it to return -EINVAL there, in
a separate patch, than convert the value in the sensor hub. What do you
think?

Thanks for the review,
Ignacio
