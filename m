Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950753;
	b=2SZYnqwpFLQwo298z4IzPphgHJem692A6tOJhbUPWsTA2Z5xAFoQWVYbkenNK1z57mZg
	 laeG4IEjJRIx23MIzUglaNnU1CpMDaswwHZ5rIHtUTUw6lrqRUsA9uibCPy5jVDKRFtEa
	 M+O2LXJ105BxWIN2MynRqFL+GPxqtAvLiUP6cI6+GPgtsYA7q+2xsFKJjuh/CjKDpB9SZ
	 iirJVDcM+H4J78TOWr7lpCWjeBkTwdAhMaNql5Ru1ZTjOGjgYuQJvPQGHlIX7s3cgODRh
	 N9WAdTBTQ7CE7QBkXZ9a5aZE4aVrLFxZLwup577XgEfIJoXDc5Se5SCX76yACdvVxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ux7YcMbKektNq1Uch3FUQyZizSdkIsFlWZGRrQE8cHM=;
	b=S6C8jHag+r4N4KSD71VaS094gqLoyVO72JT26wMmX8OrWdVIP6xklabOJD4a2HdzslrO
	 pG3kG+Yrpq5H6yq/AM/dRu1mjgoy85peDb4aRmKxZ13LWi3RyU7AQ5pMLtM+wOmQE2w6H
	 YgCfCR28uPBX1DnLdoup6+qt08MmKk1WXBws9JUgRQcVzBBhvOpIVd17YZmgO39keVvdx
	 QaNDZ7An7J6gS+KC51+G24B9/Npb+wpc29xps25qZ2tH/KCMob2o17nVtDsONwpLOhQF2
	 AsGxIhSmXpnvqZC6j9zBUEVuFYLkeQXWE+GJ/eQg0X8ZUzcWyzpt9vogJecGjrZM9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIc8g8uA;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403FA606A325
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 00:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403FA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIc8g8uA
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-18818daa3e7so57088c88.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 16:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950752; x=1797555552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ux7YcMbKektNq1Uch3FUQyZizSdkIsFlWZGRrQE8cHM=;
        b=MIc8g8uAmHMGnQ2Qmojw6pdwOkiKytbLQG8S3Ny7TNIEG+Yl5M6rCw031xWzMeZKvQ
         /fdfX9lnaPxqdCeFKEd2RKrQsngvCC5cxvaZwP4J8JOPJ8CaSTTRyFNzupnvgqoNH+kL
         u2Md0BDZObBigI+UomgQ4Qxx0ROF4Dhup1DsYBMaVB9d1+oNgU7DY1oyoPFlrWWr1c6u
         y/BFOO9JRqb8Z6ctXqr9s/pvhkP5yeAJOAZvUpHtX89o7UAqTUJDurRyVxBCFXXf4AeR
         sD/n/cS1QdVq2eIJgkVb2oxmxHZsWXduT6uZk09/V9TltkCZehtuINF8VKejeGhDmjNc
         eJ+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950752; x=1797555552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ux7YcMbKektNq1Uch3FUQyZizSdkIsFlWZGRrQE8cHM=;
        b=A3Qi22IzDvgM0l1ZLpx1q9GSf2CJoCYtoeKFaJ00gmZKYt9JK14liWYzyNW46IPCwZ
         GjNAZ7ILP1XdM5S5382Xr1xZ/lA72fvRVt0bh2oRJLJhCc+A9XXH97M9q4e5HLt10B0T
         XLtoQx7WriIjQnOdSC6UeDjl5wx49lPQgdw6/veo2XsF8xIBDRWVpHIm4fLCQdGaFnbT
         BaFVZrG2TVRSLsLQW+NmjO7OpS9BlvMs8q3x2iEq7yCBAfKr0RkHrNiodvWzGw9rxtQx
         ZRZ2/W/2Ls0hecYvovuGorHGeXlIStplqpQIYADHudU7QH1k/OrH3Bw7K9xsXr3mtfK9
         BSxA==
X-Forwarded-Encrypted: i=1; AL+hErGfV6pFfsWzYJfeJvLR91gYbXZci4A7V+WtfUfAB7Nb2SfqU4xGpt5cRT4pvIA2etjMMv8kyKtkpOks2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tiDqa5L8kXl7BL4wqTJ8MTdBArf7e1Y/IL12CSqMU6Wx2J3RS
	Nhgz6x7B5ToXz2K+Pwndj4e1tMmcgerR6emOue3/YZlET3HAYsumjOU+
X-Gm-Gg: AZFdTZeburTC/HRVgWlSoukxZXDrRhZRftwrpKaxA75TgdphytVy7MqvHCkPGqp3Cxc
	nT+RP1IHnEjWYIElBKtj6N5/4nqTyOayM56Pe5cQnRhgSOtZov06a8t166SQt9MpP6LrE/wQP9S
	iJ6HdKW+15d9FqtuP7eujkeNgi3K2t0oYw1VL1hCzUe28SzArjxJYTBnW8V7PtBqpvjef2h9XVU
	mjLJLDPR3bFO4hRten3jCrT17EtC1dj9ZaN5JYeUBxIGa//xIhnAdeAjZAO5yeRaCYPDTyw2HIn
	VPaZZV3SUIlj50Jp+NbZCQGcDFfHQQ5y07OAHnexEIRgYSs98fxOMBc4b7IiRtecyjirWhq2VQi
	aeMWsKyTJYADe98RG4rvGJrQWfwumeUN18eYjHc7o/S8kdAhel79jz3UvXQyF28iiev6l6yUIhn
	AVo/p/+s3GSpKP3IAfKO/zxHhihb0hPJs6Q+1lBMZrdYuMuH+LGyrQlsvg7VF6AYVweP+V71iqF
	GfZL/rJI78QP5UTiX+N/Gw2BqOUTk0vIGuVXl/tUJh1JLScGiMyIX/rOX2AuXDwWEOYu9DHOBy2
	OGgaT+tD5t1nqWytwfO5vcNFxvIBfNe2k987yisplMdBjp0VU+F792ty8t7L0ZZ+E+mgvy87DHh
	Gdh4xTke26eQ/kSVPU+XwujSoBeVmbeyKAe1UfJt/XtWV9oVlnSw=
X-Received: by 2002:a05:7022:294:10b0:1b5:5d4c:d28c with SMTP id a92af1059eb24-1b618d03481mr36290c88.18.1796950752168;
        Thu, 10 Dec 2026 16:59:12 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:11 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org
Subject: [PATCH 0/6] HID: hid-lenovo-go-s: suspend, resume and RGB LED fixes
Date: Thu, 10 Dec 2026 16:59:02 -0800
Message-ID: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

The driver configures the gamepad by querying the MCU after probe and then
registers the configuration attributes and the multicolor LED. Several paths
around that setup and around power management leave the device half configured
or still reachable after teardown, and the brightness callback can be reached
from a context that must not sleep. This series closes those gaps and corrects
the reply handling that costs a needless timeout. All six patches are fixes,
each with a Fixes tag and a Cc stable line.

  - Patch 1: Stop and close the device when the configuration probe fails.
  - Patch 2: Mark a reply as stray only when the wait expired or was interrupted.
  - Patch 3: Cancel the setup work on suspend rather than disable it, so it can
    be queued again.
  - Patch 4: Queue the setup work again on a resume that leaves the interface
    unreset.
  - Patch 5: Register the RGB LED callback as a blocking brightness op and close
    its gate before the transport is stopped.
  - Patch 6: Retry the MCU queries when setup fails, with a delay that grows on
    each attempt.

Derek J. Clark (6):
  HID: hid-lenovo-go-s: Stop and close device on probe failure
  HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
  HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
  HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
  HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
  HID: hid-lenovo-go-s: Retry the device query when setup fails

 drivers/hid/hid-lenovo-go-s.c | 158 +++++++++++++++++++++++-----------
 1 file changed, 110 insertions(+), 48 deletions(-)

-- 
2.56.1

