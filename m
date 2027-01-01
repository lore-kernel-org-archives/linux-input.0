Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792837;
	b=ySU9poLlk22lOSJ9m6lYn3YWvh3f2AQwXx492+i+DURBHPi0WT2YhbaV2gTVXYF6i1OY
	 S2fBZDMRAj1WTXqqkUlxBkJ2lh1Tr8uh+UiLzAeBvSSIeeByXBeaBPvRt4pBvZfSe3TPl
	 VlP5ppWI9f2UGRIhlTUANESylkddjKBSjrbrJprd3E4IYqnwPZWg8Mb/ujHQCbc/0kaRK
	 L6M5LM2TeumUmT8Lq6zYGSjSPDVAyDgiDrOiFoX1h8Fj+VQzHNNfUZvZVYdlQeSAxfCgi
	 ayMZWtQV7pnU7egmmij3BLgwqIl1LJlxmwsu6NMCaRA6CDumAggV9JsnfLNz1rQaTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zHpTs3adQONUuZJWBEdRf0WQKObF0h9M7nx7UmCsRj8=;
	b=qu3X+UgiTj/cUKTkBE3ZMkSkuqmr8OsGMo1t9WBA9D5ZWhg9rvGEg/MznNDnvg08Pz+d
	 M6hVpkbgNVnULG4J5N2lS3LYxNiHMkveZKzrXN7to5fZNCX1/rN7EROtlFbov6RfGz3Fn
	 tR6vSQFluOaE6rhAqxnBFNEaLaSryTqUZ3mDppvJ36YVSQkcBJ9nN6qKjMMG4tWumxfuX
	 DisDk1KmapdL0Ea+XmpVvOpUqzFzsRA7VBjlBIi21kliBBGONKx7v45RO82EGdUFbc9Yf
	 qYWAbVhWjkJGIqpGa+U6Ir0/wxpZTHWUmhQz7id0Zu46YjTg0pVzQ60mfcFGLjAhR5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q8jcQoZ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3426606A683
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 08:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3426606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q8jcQoZ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38abd922fc3so13812332eec.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 00:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792836; x=1799397636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zHpTs3adQONUuZJWBEdRf0WQKObF0h9M7nx7UmCsRj8=;
        b=0q8jcQoZrknaFFIe1Tgww4lYJXG2o5NIVxxQKQlJ6MwJ20wRsvYCLFpjH3b1Q17Xme
         zG/l/NbFRYh0bOAqIHv/JoxujWVcSvu9dMOWNABUYzIu0WLZQ2BYoz9kZs11q+BbNXzL
         2wCe7geAM6Mqp/FKGg4zMF7XOmJJ5OXcJhuuapFkrcF+GNY/U++NbSr8b48jUuGZRYbZ
         1apTBRLe7Z+4KhRAf+BPGQd00YOHEe7gfEdyI09CGKi0zINpGU4+BIt/XI2889O3twZe
         JiIcYQmbmC7oJIZC6rGmPrlro7VVfNlQhpq1VJxDW+zl+fGpYTrO6Luorwkbf4LI82M3
         XxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792836; x=1799397636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHpTs3adQONUuZJWBEdRf0WQKObF0h9M7nx7UmCsRj8=;
        b=yYuL+XyCG92LE7XozQtx46ZpG3iFgfW61Z7vqzQyByFo7oMtBFpA+y3Cs6l0VkcIz6
         V5eiXRkEoUcv51zj1MdNIK7bIuOmfXoqj8UyjR/s70I5MHpHY2GXicKMH6UilB0csWIP
         iofCQXN6Hh624a+M802c1H07RQAPKUr7J91uP765riY7i5+yQ+bmxoFq4OEcU3qC20ti
         3CBhseK7ieIMxglwkKYdmcoGvKXFwiRP+MJRvTPPOY00JlZBRictmgc2rnxu8+iE2FvN
         LSyRyD7CWbHULdkWiHSLAcwhYcp0t7zB+FYK5+bbzrVfJ9/Ovbfx+bGzQI3aMGrOhU0L
         hsIQ==
X-Gm-Message-State: AB4q+uGsuhMk+MyJQqqrgVgsxkOBs8/aldy4YJqegyOEHFFX/rmfLLWt
	JD0AIGDIFV4EoT8T0eIFU7SFdloh+gmN3qxNdR0nPnfsgfl/9nKyw1WY
X-Gm-Gg: AZFdTZdHGghLhDrqTzmGzJkkPW3sLvwJAOgfiRFmr5REChsUErOYwPQJaOetdCPep0Q
	N8cBPGBl96wh4+3wW2j964vMTPR9xS3nEPebTdL3v6oS8rtStP6E4y0fKIEK03BLgV1BhewUDqM
	sfpj9CdsfbDmcSGGTYz9j0ivzxtAwE8Us3ex68aXYSrwvgAshId/NsxPj2YYmgxFFmGWeUyM/pa
	rFTofbMEvaXcz9vpkRu7rb94XrUMA1xcKJN8u34XIDBSaXYOG3/nuJD+h3904oYdSElEQ4j7YYn
	lS3AgdY8BvLAq91IhRwr/+UGxMYiaCnTjj2pmkzPrjRECc6LA8RIn7ncPp7y7FgJCr15LFpceyx
	ZR0Fbj57Ej0tVTkkCpXdNuP5CPbI5mM5Y+hQ0oYADUW3mZ4bU+MmnnjUqOVK89PkOUK3BGfyICs
	nmfZg8gA/+leqahNpmiECB9OzKxGWXAnLpzIKnn+tI+5Okb2P9w7GtzhUyE1O4AN4kCC1U5mXi8
	PYOISxxBqcfkSsOmvnPMNFDZBPM6FO62eZndC/97EDwVQlyEO28bBcVhrGnogg1R4hcF1IGkX2+
	Q6Stw0KPU4hkPCA9G9Hbsv0l6K/4MckW3LQK7ua/tR0EYJ9Bk3cTXrJ8vzeczgSsRdTcC/z7cbJ
	1d5RZlrHoPipYETijR0CnU5mJHXIxihHFwU57I46WvVBKOot+EPCy19cVd0yzXsGH0b7U3NYu77
	c=
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr41300004eec.4.1798792835571;
        Fri, 01 Jan 2027 00:40:35 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:35 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca
Subject: [PATCH v4 0/8] HID: hid-lenovo-go-s: Setup, RGB and suspend fixes
Date: Fri,  1 Jan 2027 00:40:24 -0800
Message-ID: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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

The driver configures the gamepad by querying the MCU after probe and
then registers the configuration attributes and the multicolor LED.
Several paths around that setup and around power management leave the
device half configured or still reachable after teardown, runtime
suspend closes the interface under config traffic, and the LED
brightness callback can be reached from a context that must not
sleep. This series closes those gaps and corrects the reply handling
that costs a needless timeout. All eight patches are fixes, each with
a Fixes tag and a Cc stable line.

- Patch 1: Stop and close the device when the configuration probe
  fails.
- Patch 2: Mark a reply as stray only when the wait expired or was
  interrupted.
- Patch 3: Cancel the setup work on suspend rather than disable it,
  so it can be queued again.
- Patch 4: Queue the setup work again on a resume that leaves the
  interface unreset.
- Patch 5: Register the RGB LED callback as a blocking brightness op
  and drain writes before the transport is stopped.
- Patch 6: Let config traffic wake the interface, queue setup from
  any resume that finds registration incomplete, and drain the setup
  worker under a suspend flag.
- Patch 7: Retry the MCU queries when setup fails, with a delay that
  grows on each attempt.
- Patch 8: Fix the OS mode restore after a device reset, so only a
  mode a store or a GET reply provided is written back.

There are some known behaviors flagged by my local Sashiko runs that I
attempted to fix, but the solutions introduced more issues that were
worse than the initial problem the solve:

- raw_event() caches the OS mode without taking os_mode_mutex because
  it runs in atomic context where sleeping is not allowed. The
  accessors use READ_ONCE and WRITE_ONCE so no torn value is possible,
  and any staleness lasts at most until the OS mode query at the end
  of the next setup pass reconciles it against the device.

- The mode restore writes the cached mode without reading it back, as
  a check would add bus traffic and a failure mode where the MCU never
  answers the GET. Setup query runs immediately after, so a failed
  restore will reflect in the sysfs.

- Setup registers the attributes only after the MCU answers every
  query, including the OS mode GET. That is intentional as registering
  would spawn attributes that do not reflect the device state.

--
v4:
 - Take rgb_cfg_lock in the profile store so a store cannot race the
   queued brightness work.
 - Drop the cached brightness update, a queued write that went stale
   would restore the wrong level after resume.
 - Flush the queued brightness work after unregistering the class
   device, so a store queued past the core's own flush cannot write on
   a closed transport.
 - Skip the retry re-queue while suspended and let a system resume
   re-arm the retries, so racing into the suspend window neither burns
   retries nor logs a false give-up.
 - Leave retries spent after a give-up while the device is awake, only
   a device reset starts them over.
 - Move the retry decision and the give-up log under cfg_mutex because
   v3 touched the count with no lock at all.
 - Charge retries only to the session that started the pass, so a reset
   arriving mid-flight cannot steal an attempt from the new session.
 - Serialize OS mode stores and the restore against each other with
   os_mode_mutex, reads use READ_ONCE because raw_event answers from
   atomic context.
 - Block config traffic while a system suspend drains the setup work,
   so a wake dispatched mid-drain cannot reopen the gate.
 - Queue setup from any resume that finds registration incomplete,
   covering a device already runtime suspended at system suspend.
 - Take rgb_cfg_lock in the RGB show handlers so a show GET reply
   cannot land while a store composes its tuple.
 - Re-queue with mod_delayed_work so a resume re-clocks setup when a
   retry already holds it pending.
 - Add patch 6. Let config traffic wake the interface.
 - Add patch 8. Fix the OS mode restore after a device reset.
v3: https://lore.kernel.org/linux-input/20261216185036.4054918-1-derekjohn.clark@gmail.com/
 - Initialize the default brightness and clear LED_UNREGISTERING before
   registration so a re-registered LED does not stay dark.
 - Add the Fixes line for the move of attribute init after the device
   query.
 - Compose and write the RGB profile under a driver-owned rgb_cfg_lock
   instead of led_access.
 - Skip led_access in the callback because the LED core flushes the
   blocking work while holding it.
 - Suspend and drain the queued brightness work through the core with
   LED_CORE_SUSPENDRESUME. The LED now goes off at suspend and comes back
   at resume, the core's own semantics.
 - Check the suspended gate under cfg_mutex so an in-flight write drains
   before suspend returns.
v2: https://lore.kernel.org/all/20261215233634.1433248-1-derekjohn.clark@gmail.com/
 - Clear the driver data pointer when the configuration probe fails.
 - Report the interface as ready only when the probe succeeded.
 - Unregister the LED class device when devm_device_add_group() fails.
 - Check the configuration state once before queueing setup on resume.
 - Drop the schedule_delayed_work() check when queueing setup.
 - Gate every MCU write while suspended, not only brightness writes.
 - Drain queued LED work before the transport is stopped.
 - Unregister the LED class device before the transport is closed.
 - Guard the unregister and the suspend drain on the registered flag.
 - Hold led_access while an RGB profile is composed and written.
 - Clamp brightness above the maximum and publish the applied value.
 - Clear the suspended flag once on a resume that resets the device.
 - Clear the setup attempt count on resume.
v1: https://lore.kernel.org/all/20261211005908.1162868-1-derekjohn.clark@gmail.com/

Derek J. Clark (8):
  HID: hid-lenovo-go-s: Stop and close device on probe failure
  HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
  HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
  HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
  HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
  HID: hid-lenovo-go-s: Let config traffic wake the interface
  HID: hid-lenovo-go-s: Retry the device query when setup fails
  HID: hid-lenovo-go-s: Fix the OS mode restore after a device reset

 drivers/hid/hid-lenovo-go-s.c | 404 ++++++++++++++++++++++++----------
 1 file changed, 292 insertions(+), 112 deletions(-)

base-commit: 52a657c482cab1c8054ed1ed5acdfe5f7200bda3
--
2.56.1
