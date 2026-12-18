Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607756;
	b=Dw+2rtWTv4+/VidJlsxAIhjvws8GUq/07J1gk/rPPvd4GQxdYnBZTyutOMY1O38/hXP+
	 bmgQ5d4DTB92XRFpG6lwPyecZfMwdu8Xg6zi7pcRHEKS6zPaGgwHAlcDXvwNOtW+grmm/
	 4Yrg8p4jdOhpBZGASjmFeWhi21xTNdXhn92uhkRNwh9BDGM980YDocPqmumetw9SqMRp9
	 PbQ0WU5UfsAPGb4AqnvASjI/3LOqK55OmXQAfgm8wB+z3ObfinoP7Gno7BLyG4GxhyzTv
	 +OyMmgoLJLMgwg2VOGE7uTLsVZ+YYn9/Man+LpkERlBIHZLM+wlkDbxKljVn3C4T7RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=gUeXQwHplkNiia5NPszzwrfxwRK3n1XDYT5sJpVe+9o=;
	b=keZzsFLUWivy/1f4JAMJBRVgysuLlPP26lmwstY26k64QO74katx3dWceb0GJ4CExoeZ
	 6WitnK+dSvPnFBKEVfMC6PMlzou9Vf0cK0VlD4lCgI/97R08gqMqxlhUhQu1z2mvLNewe
	 fZBcaFTt/O82ZmlHmZXDghmJul6BL/me3CkxpGzvXJU2vESXTdm2QeyaSI/XiAjCdRlLS
	 Rt8pKXk1x0V1M81pdZMZ8cfUVGf8hTOfnOjGG5HSzYbg/jcb0pvvYdTllvdikejMqrb9N
	 bZJcmqENG7pNjAg/vJuWvf5b5mKjD2GzWx/v7CPB4AQrnG/QXr3fBlvWtufkezOOx4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EL9EV1N6;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86247606A688
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 15:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86247606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EL9EV1N6
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1058647f8f.1
        for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 07:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607753; x=1798212553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUeXQwHplkNiia5NPszzwrfxwRK3n1XDYT5sJpVe+9o=;
        b=EL9EV1N6Z1VZbnxj4Jvjt8kgBONBTZxG86wL3EFBNrQgnPKEhAXvpjKpKYBQ/WtdUG
         Lb0K+sV1SppCd7EE/K5RrbZCqb20Auy4Lon9GbSvVvorWRG9sEXXSsz3l0wtrlLGiYyP
         gNrfckRyr5EPSp/80H4ycyncRJyqaonRFFRTKhPrUgdt5xJZimIdJ1pZ4Ta/xv7M/PlC
         i0noAfV4B2Mq6BeO3PWlxC+oHpGYayGiexZxKl0DqAWXRxQw35PEurmCVIjCSGnqVHqh
         /DCi6gCl5/QCNEqPIJ3KTKnB/GBs1oN4UQZA8FrB/p8iTXFEvVxuExbBlYIYqjUEeDhO
         uydw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607753; x=1798212553;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gUeXQwHplkNiia5NPszzwrfxwRK3n1XDYT5sJpVe+9o=;
        b=rv3+Abtj5BQaYQObNIEu5XzG4Qz3tk41XMIe15wRbVfpvoNLHh3KbkJIQIWRZ2wOJN
         iUgvBtMcGiifYNuGJAcxVNgmfeUxt4cYBS1nEa78skSRFsdqWd6XQX3Jv/owFk0vF+wy
         bteEoNUWkcYgCVYcjkCUKEgogOTj+z/YD32nTqIlIi18POkOEv4hynWgD4moW7HKi4Ap
         hyHQdLbdh0ilarYmlpnlXVHl9yUkGX9JupRIPhWCpa+gzo+6byiR/HcL3EqSw2FQkOGf
         Qma6XL13EgwQqoEISmziRKmZGkFEuHFN2PpSfJFIsesNfds8EoeJ/z96MFbd1fXGQqrQ
         G+rw==
X-Forwarded-Encrypted: i=1; AL+hErH5ORPUD8EY/Ze5tUHRWnGMGJKcyjhyGTCEaTGG+AllnsRrtT8UoMgtdcLiw5VIFz43Wv1zFSLM+Xaxrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpnMsoubaYfKouRxh1o00H+idXb2gbfj7Cp47WULEzyMrvXWyS
	3L4L31r246AdK1VgU8JjVRcFlwGo1Pl2ZE8MxPx8QET07oI4bEe9cotQijYVxpvs7Ug=
X-Gm-Gg: AZFdTZdBLagnQHcUwBSVPqCobwFVXnYVs9Blbc0WUNyRXeouyHc0B+onYiO3wTbtxjU
	kt6P6HJZn++Uh5kjAlsqNNpGwR0817tPXZYW3+9joLyImXiHU6YcXUTwJHOjVawbx4vq7qQxRqO
	YcsJIouMcMp1Oasq+OIyc3NfPnbuMZZ26o7OUdZ1QKbkT4N2cPH280fret0/CvKoS93xf6eZots
	5PxINiQ5Oiww0fS0dWGbV1p8R5vTK24mH9csypmGfv2JazL8v3lYsHojXdoMZ57IX7nK5EV87nd
	dzzfEbTtIyn3RoieyAkmJuEUcE4xbQZ7ZVD84Zr5xcY3MnEnxpm6+OvrDKr5pubAqYLeL431T6g
	Q6/Njk0aAoEYaviMQTZuTvS79zq75vo3qEN9YyKR/e1gVSuSBksWIEu9zcuZqOmmUkk/jkhOBcj
	1dIGf6Tb9RbHrkawHM5fLg06YNNiq9stPi72I+p1jM7gKx+9r2iX6KtCEhzSgO3S0wWfgV8GpkX
	UYHyVvqNB6CgqtZtcDkBMov94sB8vrcrACxOTHJ/+ar4cuISjTfvX7NAgdbiP7P2TRGtUDuh7W/
	/hFvByOem+G8eUOvb+06H4Z3fKoPp1rADTsXeekjeS4MiwlzMKaairI1khhOUFcekservlIToOS
	+eUG207qbx+ZB2XxryqLpNjFx02xf9C2U2mOVlQ==
X-Received: by 2002:a05:6000:2301:b0:4ec:d913:46be with SMTP id ffacd0b85a97d-4ecd9134864mr7464436f8f.53.1797607752467;
        Fri, 18 Dec 2026 07:29:12 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm19351641f8f.0.2026.12.18.07.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:11 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Charles Hsu <hsu.yungteng@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-hwmon@vger.kernel.org,
	=?utf-8?q?Carsten_Spie=C3=9F?= <mail@carsten-spiess.de>,
	Zev Weiss <zev@bewilderbeest.net>,
	Robert Marko <robert.marko@sartura.hr>,
	Leo Yang <leo.yang.sy0@gmail.com>,
	Cedric Encarnacion <cedricjustine.encarnacion@analog.com>,
	Noah Wang <noahwang.wang@outlook.com>,
	Wensheng Wang <wenswang@yeah.net>,
	Cosmo Chou <chou.cosmo@gmail.com>,
	Vincent Jardin <vjardin@free.fr>,
	Duke Du <dukedu83@gmail.com>,
	Luka Perkov <luka.perkov@sartura.hr>,
	Igor Reznichenko <igor@reznichenko.net>,
	Debjit Ghosh <debjit.ghosh@hpe.com>,
	Georgi Vlaev <gvlaev@juniper.net>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Colin Huang <u8813345@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Yuxi Wang <Yuxi.Wang@monolithicpower.com>,
	Benedikt Niedermayr <benedikt.niedermayr@siemens.com>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	Delphine CC Chiu <Delphine_CC_Chiu@Wiwynn.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Sanman Pradhan <psanman@juniper.net>,
	linux-gpio@vger.kernel.org,
	Henrik Rydberg <rydberg@bitmath.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	James Seo <james@equiv.tech>,
	Ethan Jimmy <duhxu0@gmail.com>,
	Jean Delvare <jdelvare@suse.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Jack Doan <me@jackdoan.com>,
	George Joseph <george.joseph@fairview5.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Eugene Shalygin <eugene.shalygin@gmail.com>,
	Luca Tettamanti <kronos.it@gmail.com>,
	Ed Brindley <kernel@maidavale.org>,
	Denis Pauk <pauk.denis@gmail.com>,
	Javier Carrasco <javier.carrasco.cruz@gmail.com>,
	Marius Zachmann <mail@mariuszachmann.de>,
	Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	=?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
	Juerg Haefliger <juergh@proton.me>,
	Marius Cristea <marius.cristea@microchip.com>,
	Kevin Jia <kjia@nexthop.ai>,
	Cryolitia PukNgae <cryolitia@uniontech.com>,
	Tim Harvey <tharvey@gateworks.com>,
	Jean-Marie Verdun <verdun@hpe.com>,
	Nick Hawkins <nick.hawkins@hpe.com>,
	Nikita Dubrovskih <testname142@gmail.com>,
	Andre Werner <andre.werner@systec-electronic.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Brett Creeley <brett.creeley@amd.com>,
	Guillaume Ligneul <guillaume.ligneul@gmail.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Jonas Malaco <jonas@protocubo.io>,
	Ninad Palsule <ninad@linux.ibm.com>,
	Vasileios Amoiridis <vasileios.amoiridis@cern.ch>,
	Saravanan Sekar <sravanhome@gmail.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	=?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Michael Walle <mwalle@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Changhuang Liang <changhuang.liang@starfivetech.com>,
	Maximilian Luz <luzmaximilian@gmail.com>,
	Ivor Wanders <ivor@iwanders.net>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	linux-input@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linuxppc-dev@lists.ozlabs.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	openbmc@lists.ozlabs.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 00/20] hwmon: Various improvements around *_device_id arrays
Date: Fri, 18 Dec 2026 16:27:56 +0100
Message-ID: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=14786; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=eK86pSPH31NO1WE3YVoH7M1iU55FCT4hA/hVNjk6rdM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVD+CYBkhDmzTt9bhV/AJHKkmfuaWnELABScf VJHW3urvJGJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVQ/gAKCRCPgPtYfRL+ TkMNCACoHKo9cqGE7UUi70fj4jAIyEQ9Dcv9i6Vhdms6AYZWMA1qeM7zcSPHNr8cl9bFlR0IOXE jizeWbfLGv48J0/0aap7wu82pFs4S/rZ+KotTAnn8KbOcNCJDO63uC3r452MQLIphkUWKFXGt5M ItAAXWMKBDbtZ74XazYZxgYgrz5LS3TyiWAXD1C/tmeBgW8BExzQCSv/gHa+xuJeDevO1zSILBV XMXn5hWb2sX89RDXEHCTyXvo72GqZF8/c6KKkOLacvHIZ+Ioh9Rbp2VnccrxPD6jO/8C/F0l47e zyRvi1Ue0Go7dTgDHTeOaLLGxmRbQs2OULw8r6b5YuJu/ux7
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Hello,

I want to make .driver_data for various *_device_id structs an anonymous
union. See
https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre.com/
for a more verbose description of the quest. The overall goal is to
improve on type-safety and handle platforms with
sizeof(void*) > sizeof(long)[1].

To be able to do that, all the structs must use designated
initializers---this is only a small downside because designated
initializers are generally better readable for humans.

This series converts the drivers below drivers/hwmon to these designated
with a few changes left and right of that.

Apart from the first 5 patches the modifications don't introduce changes
to the compiled drivers, which I verified for x86_64 and arm64.

The last patch is only about unifying how the various *_device_id are
written. If you consider that churn, just drop it. It's not important
for my quest.

Best regards
Uwe

[1] This is about CHERI[2]. These machines are not yet supported by Linux
    but this is being worked on. This series is nice because it has
    benefit for mainline and paves the way for CHERI at the same time.
[2] https://lwn.net/Articles/1037974/

Uwe Kleine-König (20):
  hwmon: Enable device-tree autoloading for various drivers
  hwmon: Drop __maybe_unused for various *_device_id
  hwmon: (pmbus/max20751) Unconditionally reference of_device_id array
  hwmon: (isl28022) Reference of device table in driver struct
  hwmon: (axi-fan-control) Simplify device matching
  hwmon: (pmbus/e50sn12051) Drop unused assignment of i2c_device_id
    driver data
  hwmon: (pmbus/mp2985) Drop unused assignment of i2c_device_id driver
    data
  hwmon: (pmbus/mp5926) Drop unused assignment of i2c_device_id driver
    data
  hwmon: (pmbus/mp29502) Drop unused assignment of i2c_device_id driver
    data
  hwmon: (adt7310) Drop unused assignment of spi_device_id driver data
  hwmon: (ltc2947) Drop unused assignment of spi_device_id driver data
  hwmon: (max31722) Drop unused assignment of spi_device_id driver data
  hwmon: (simatic-ipc-ec-sensors) Use designated initializer for
    acpi_device_id array
  hwmon: Use designated initializers for i2c_device_id arrays
  hwmon: Use designated initializer for dmi_system_id arrays
  hwmon: (raspberrypi-pmic) Use designated initializer for
    platform_device_id array
  hwmon: (scmi-hwmon) Use designated initializer for scmi_device_id
    array
  hwmon: Use designated initializers for spi_device_id arrays
  hwmon: (hp-wmi-sensors) Use designated initializer for wmi_device_id
    array
  hwmon: Unify style of various *_device_id arrays

 drivers/hwmon/acer-aspire14-ec.c        |   2 +-
 drivers/hwmon/acpi_power_meter.c        |   7 +-
 drivers/hwmon/ad7314.c                  |  13 +-
 drivers/hwmon/ad7414.c                  |   6 +-
 drivers/hwmon/ad7418.c                  |  26 +-
 drivers/hwmon/adc128d818.c              |   6 +-
 drivers/hwmon/adcxx.c                   |  19 +-
 drivers/hwmon/adm1025.c                 |   9 +-
 drivers/hwmon/adm1031.c                 |   9 +-
 drivers/hwmon/adm1177.c                 |   2 +-
 drivers/hwmon/adm9240.c                 |  13 +-
 drivers/hwmon/ads7828.c                 |  17 +-
 drivers/hwmon/adt7310.c                 |   6 +-
 drivers/hwmon/adt7462.c                 |   2 +-
 drivers/hwmon/adt7475.c                 |  27 +-
 drivers/hwmon/aht10.c                   |  29 +-
 drivers/hwmon/amc6821.c                 |   5 +-
 drivers/hwmon/applesmc.c                |  78 +++--
 drivers/hwmon/aquacomputer_d5next.c     |   1 -
 drivers/hwmon/as370-hwmon.c             |   2 +-
 drivers/hwmon/asc7621.c                 |  10 +-
 drivers/hwmon/aspeed-g6-pwm-tach.c      |   2 +-
 drivers/hwmon/aspeed-pwm-tacho.c        |   6 +-
 drivers/hwmon/asus-ec-sensors.c         |   5 +-
 drivers/hwmon/asus_atk0110.c            |   4 +-
 drivers/hwmon/asus_rog_ryujin.c         |  27 +-
 drivers/hwmon/asus_wmi_sensors.c        |   2 +-
 drivers/hwmon/axi-fan-control.c         |  22 +-
 drivers/hwmon/chipcap2.c                |   2 +-
 drivers/hwmon/corsair-cpro.c            |   2 +-
 drivers/hwmon/corsair-psu.c             |   2 +-
 drivers/hwmon/dell-smm-hwmon.c          |   1 -
 drivers/hwmon/dme1737.c                 |   9 +-
 drivers/hwmon/ds1621.c                  |  21 +-
 drivers/hwmon/eic7700-pvt.c             |   2 +-
 drivers/hwmon/emc1403.c                 |  66 ++++-
 drivers/hwmon/emc1812.c                 |  31 +-
 drivers/hwmon/emc2305.c                 |   4 +-
 drivers/hwmon/fs1603.c                  |  54 ++--
 drivers/hwmon/fschmd.c                  |  29 +-
 drivers/hwmon/g762.c                    |   2 +-
 drivers/hwmon/gigabyte_waterforce.c     |   1 -
 drivers/hwmon/gpd-fan.c                 |  11 +-
 drivers/hwmon/gpio-fan.c                |   4 +-
 drivers/hwmon/gsc-hwmon.c               |   4 +-
 drivers/hwmon/gxp-fan-ctrl.c            |   4 +-
 drivers/hwmon/hih6130.c                 |   6 +-
 drivers/hwmon/honor-fmi.c               |   2 +-
 drivers/hwmon/hp-wmi-sensors.c          |   4 +-
 drivers/hwmon/hs3001.c                  |   5 +-
 drivers/hwmon/i5500_temp.c              |   1 -
 drivers/hwmon/ibmpowernv.c              |   4 +-
 drivers/hwmon/iio_hwmon.c               |   2 +-
 drivers/hwmon/ina209.c                  |   6 +-
 drivers/hwmon/ina238.c                  |  41 ++-
 drivers/hwmon/ina2xx.c                  |  65 +++--
 drivers/hwmon/ina3221.c                 |   2 +-
 drivers/hwmon/ionic-hwmon.c             |   4 +-
 drivers/hwmon/isl28022.c                |   5 +-
 drivers/hwmon/jc42.c                    |   2 +-
 drivers/hwmon/kbatt.c                   |   2 +-
 drivers/hwmon/kfan.c                    |   2 +-
 drivers/hwmon/lan966x-hwmon.c           |   2 +-
 drivers/hwmon/lan969x-fan.c             |   2 +-
 drivers/hwmon/lenovo-ec-sensors.c       |   2 +-
 drivers/hwmon/lm63.c                    |  31 +-
 drivers/hwmon/lm70.c                    |  29 +-
 drivers/hwmon/lm73.c                    |   3 +-
 drivers/hwmon/lm75.c                    | 201 ++++++++-----
 drivers/hwmon/lm78.c                    |   9 +-
 drivers/hwmon/lm83.c                    |   9 +-
 drivers/hwmon/lm85.c                    |  79 +++--
 drivers/hwmon/lm87.c                    |   2 +-
 drivers/hwmon/lm90.c                    | 257 +++++++++++-----
 drivers/hwmon/lm92.c                    |   9 +-
 drivers/hwmon/lm95234.c                 |   9 +-
 drivers/hwmon/lm95245.c                 |   6 +-
 drivers/hwmon/lochnagar-hwmon.c         |   2 +-
 drivers/hwmon/ltc2945.c                 |   5 +-
 drivers/hwmon/ltc2947-core.c            |   2 +-
 drivers/hwmon/ltc2947-spi.c             |   4 +-
 drivers/hwmon/ltc4151.c                 |   6 +-
 drivers/hwmon/ltc4222.c                 |   1 -
 drivers/hwmon/ltc4260.c                 |   1 -
 drivers/hwmon/ltc4261.c                 |   1 -
 drivers/hwmon/ltc4282.c                 |   2 +-
 drivers/hwmon/ltc4283.c                 |   2 +-
 drivers/hwmon/ltq-cputemp.c             |   2 +-
 drivers/hwmon/macsmc-hwmon.c            |   2 +-
 drivers/hwmon/max1111.c                 |  19 +-
 drivers/hwmon/max16065.c                |  26 +-
 drivers/hwmon/max1619.c                 |   5 +-
 drivers/hwmon/max1668.c                 |  13 +-
 drivers/hwmon/max31722.c                |   6 +-
 drivers/hwmon/max31730.c                |   6 +-
 drivers/hwmon/max31760.c                |   2 +-
 drivers/hwmon/max31827.c                |  19 +-
 drivers/hwmon/max6621.c                 |   4 +-
 drivers/hwmon/max6639.c                 |   5 +-
 drivers/hwmon/max6650.c                 |  19 +-
 drivers/hwmon/max6697.c                 |  67 +++--
 drivers/hwmon/mc13783-adc.c             |   5 +-
 drivers/hwmon/mc34vr500.c               |  10 +-
 drivers/hwmon/mcp3021.c                 |  18 +-
 drivers/hwmon/mcp9982.c                 |  41 ++-
 drivers/hwmon/nct6775-i2c.c             | 112 +++++--
 drivers/hwmon/nct7363.c                 |   4 +-
 drivers/hwmon/npcm750-pwm-fan.c         |  11 +-
 drivers/hwmon/nsa320-hwmon.c            |   4 +-
 drivers/hwmon/ntc_thermistor.c          |  84 +++---
 drivers/hwmon/nzxt-kraken2.c            |   1 -
 drivers/hwmon/nzxt-kraken3.c            |   1 -
 drivers/hwmon/nzxt-smart2.c             |   5 +-
 drivers/hwmon/occ/p8_i2c.c              |   2 +-
 drivers/hwmon/occ/p9_sbe.c              |   2 +-
 drivers/hwmon/pmbus/acbel-fsg032.c      |   2 +-
 drivers/hwmon/pmbus/adm1275.c           |  73 +++--
 drivers/hwmon/pmbus/adp1050.c           |  38 ++-
 drivers/hwmon/pmbus/aps-379.c           |   6 +-
 drivers/hwmon/pmbus/bel-pfe.c           |  10 +-
 drivers/hwmon/pmbus/bpa-rs600.c         |  15 +-
 drivers/hwmon/pmbus/crps.c              |   2 +-
 drivers/hwmon/pmbus/d1u74t.c            |   6 +-
 drivers/hwmon/pmbus/delta-ahe50dc-fan.c |   4 +-
 drivers/hwmon/pmbus/dps920ab.c          |   9 +-
 drivers/hwmon/pmbus/e50sn12051.c        |   7 +-
 drivers/hwmon/pmbus/fs1412.c            |  18 +-
 drivers/hwmon/pmbus/fsp-3y.c            |   9 +-
 drivers/hwmon/pmbus/hac300s.c           |   2 +-
 drivers/hwmon/pmbus/ibm-cffps.c         |  21 +-
 drivers/hwmon/pmbus/ina233.c            |   6 +-
 drivers/hwmon/pmbus/inspur-ipsps.c      |   2 +-
 drivers/hwmon/pmbus/ir35221.c           |   1 -
 drivers/hwmon/pmbus/ir36021.c           |   6 +-
 drivers/hwmon/pmbus/ir38064.c           |   7 +-
 drivers/hwmon/pmbus/irps5401.c          |   1 -
 drivers/hwmon/pmbus/isl68137.c          | 373 ++++++++++++++++++------
 drivers/hwmon/pmbus/lm25066.c           |  48 ++-
 drivers/hwmon/pmbus/lt3074.c            |   6 +-
 drivers/hwmon/pmbus/lt7182s.c           |   7 +-
 drivers/hwmon/pmbus/ltc2978.c           | 133 ++++++---
 drivers/hwmon/pmbus/ltc4286.c           |   8 +-
 drivers/hwmon/pmbus/lx1308.c            |   3 +-
 drivers/hwmon/pmbus/max16064.c          |   1 -
 drivers/hwmon/pmbus/max16601.c          |  17 +-
 drivers/hwmon/pmbus/max20730.c          |  37 ++-
 drivers/hwmon/pmbus/max20751.c          |  27 +-
 drivers/hwmon/pmbus/max20826.c          |  42 ++-
 drivers/hwmon/pmbus/max20830.c          |   2 +-
 drivers/hwmon/pmbus/max20860a.c         |   6 +-
 drivers/hwmon/pmbus/max31785.c          |   3 +-
 drivers/hwmon/pmbus/max34440.c          |  49 +++-
 drivers/hwmon/pmbus/max8688.c           |   1 -
 drivers/hwmon/pmbus/mp2856.c            |  23 +-
 drivers/hwmon/pmbus/mp2888.c            |   9 +-
 drivers/hwmon/pmbus/mp2891.c            |   6 +-
 drivers/hwmon/pmbus/mp2925.c            |   8 +-
 drivers/hwmon/pmbus/mp29502.c           |   8 +-
 drivers/hwmon/pmbus/mp2975.c            |  28 +-
 drivers/hwmon/pmbus/mp2985.c            |  10 +-
 drivers/hwmon/pmbus/mp2993.c            |   6 +-
 drivers/hwmon/pmbus/mp5023.c            |   9 +-
 drivers/hwmon/pmbus/mp5920.c            |   1 -
 drivers/hwmon/pmbus/mp5926.c            |   4 +-
 drivers/hwmon/pmbus/mp5990.c            |  20 +-
 drivers/hwmon/pmbus/mp9941.c            |   6 +-
 drivers/hwmon/pmbus/mp9945.c            |  10 +-
 drivers/hwmon/pmbus/mpq7932.c           |  11 +-
 drivers/hwmon/pmbus/mpq82d00.c          |  10 +-
 drivers/hwmon/pmbus/mpq8646.c           |   8 +-
 drivers/hwmon/pmbus/mpq8785.c           |  40 ++-
 drivers/hwmon/pmbus/pim4328.c           |  33 ++-
 drivers/hwmon/pmbus/pli1209bc.c         |   3 +-
 drivers/hwmon/pmbus/pm6764tr.c          |   9 +-
 drivers/hwmon/pmbus/pmbus.c             | 134 ++++++---
 drivers/hwmon/pmbus/pxe1610.c           |   1 -
 drivers/hwmon/pmbus/q54sj108a2.c        |  29 +-
 drivers/hwmon/pmbus/sq24860.c           |   6 +-
 drivers/hwmon/pmbus/stef48h28.c         |   9 +-
 drivers/hwmon/pmbus/tda38640.c          |   8 +-
 drivers/hwmon/pmbus/tda38740.c          |  12 +-
 drivers/hwmon/pmbus/tps25990.c          |  22 +-
 drivers/hwmon/pmbus/tps40422.c          |   1 -
 drivers/hwmon/pmbus/tps53679.c          |  93 ++++--
 drivers/hwmon/pmbus/tps546d24.c         |   8 +-
 drivers/hwmon/pmbus/ucd9000.c           |  49 ++--
 drivers/hwmon/pmbus/ucd9200.c           |  55 ++--
 drivers/hwmon/pmbus/vt7505.c            |  26 +-
 drivers/hwmon/pmbus/xdp710.c            |   2 +-
 drivers/hwmon/pmbus/xdp720.c            |  20 +-
 drivers/hwmon/pmbus/xdpe12284.c         |  13 +-
 drivers/hwmon/pmbus/xdpe152c4.c         |  11 +-
 drivers/hwmon/pmbus/xdpe1a2g7b.c        |   7 +-
 drivers/hwmon/pmbus/zl6100.c            |  89 ++++--
 drivers/hwmon/powerz.c                  |   1 -
 drivers/hwmon/powr1220.c                |  10 +-
 drivers/hwmon/prom21-xhci.c             |   2 +-
 drivers/hwmon/pt5161l.c                 |  10 +-
 drivers/hwmon/pwm-fan.c                 |   4 +-
 drivers/hwmon/raspberrypi-pmic-hwmon.c  |   2 +-
 drivers/hwmon/scmi-hwmon.c              |   7 +-
 drivers/hwmon/scpi-hwmon.c              |  11 +-
 drivers/hwmon/sg2042-mcu.c              |   2 +-
 drivers/hwmon/sht15.c                   |   2 +-
 drivers/hwmon/sht3x.c                   |  23 +-
 drivers/hwmon/sht4x.c                   |  18 +-
 drivers/hwmon/shtc1.c                   |  13 +-
 drivers/hwmon/simatic-ipc-ec-sensors.c  |   7 +-
 drivers/hwmon/sis5595.c                 |   1 -
 drivers/hwmon/sl28cpld-hwmon.c          |   2 +-
 drivers/hwmon/sparx5-temp.c             |   2 +-
 drivers/hwmon/spd5118.c                 |   2 +-
 drivers/hwmon/starfive-pwm-fan.c        |   2 +-
 drivers/hwmon/stts751.c                 |   9 +-
 drivers/hwmon/surface_fan.c             |   2 +-
 drivers/hwmon/surface_temp.c            |   2 +-
 drivers/hwmon/tc654.c                   |   1 -
 drivers/hwmon/thmc50.c                  |   9 +-
 drivers/hwmon/tmp102.c                  |   2 +-
 drivers/hwmon/tmp103.c                  |   6 +-
 drivers/hwmon/tmp108.c                  |  28 +-
 drivers/hwmon/tmp401.c                  |  37 ++-
 drivers/hwmon/tmp421.c                  |  37 ++-
 drivers/hwmon/tmp464.c                  |  19 +-
 drivers/hwmon/tmp513.c                  |  18 +-
 drivers/hwmon/tps23861.c                |   8 +-
 drivers/hwmon/tsc1641.c                 |   6 +-
 drivers/hwmon/ultra45_env.c             |   2 +-
 drivers/hwmon/vt8231.c                  |   1 -
 drivers/hwmon/w83773g.c                 |   9 +-
 drivers/hwmon/w83781d.c                 |  19 +-
 drivers/hwmon/w83795.c                  |   9 +-
 drivers/hwmon/xgene-hwmon.c             |   4 +-
 233 files changed, 2790 insertions(+), 1354 deletions(-)


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.53.0

