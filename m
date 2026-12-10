Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992EF606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b15FJvDE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbaoi-0008KR-Cc; Thu, 10 Dec 2026 04:52:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xbaoX-0008Jx-Kd
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:51:53 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xbaoV-0005PW-BM
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:51:49 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1798848f8f.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 01:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796896303; x=1797501103;
 darn=nongnu.org; 
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yoo3p2mOWIKFOwSu4tauVcmzSvAr/fneokpx+JEvUFk=;
 b=b15FJvDEUcgccduUtmUiA3RPS76SOD5kusI32Qg2srQyyu/JwzzOQFWpdOfUI8X2JX
 Ax+DhNnqnj29Jf/ojAoH91R/jsomgcfAZ2jgqTv3/b+gjbELUhxhmV7vEZHFJkF0UXop
 8uZuRSkIr9ECJiRcl0RjXgiLgu5U3pZsV33vCDPpuno2yAxVxKOVyzSabGCQMpA7YxmA
 D5/mubn2RP2p/24LArry81lxPdmhAY+lWzctyH7flJjkJlIsSZ8MeJwkn5WAEYOuNFye
 2W161pHnVMcCa/yjqLOXKmE44XzJP4+l4/kIs5SgpoiwXdsaTOu2TkmX1muAC9p43SAV
 F1gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896303; x=1797501103;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yoo3p2mOWIKFOwSu4tauVcmzSvAr/fneokpx+JEvUFk=;
 b=gnx4AX08J2ZvOOKdOfVTU0VTEQlS4edV1bPVHFnZ0RPVcTLT3jwzOf5+zyN5Yj84+3
 d1AN966FoY7zlBIsX3zjvC31ehUw+OKWwxjWdx/e7XS6C+FHH9g85S5peXjA+XPFfEhd
 KHeY6GoirTafq9jVfUATxYeRGmDw7PkLulVDTaELrl7/QoqkZUdN8YAcp1sCTXYRZDc4
 akWdMeqd4nrwzmIQncRIGxEZjZsTVSpWc9NkIxMR7fEIgTX9YhEdaf7wgREVehbLzJgl
 Jr3og+tDUiyZP04ZG0QkgXCzq5YbguFrS0mWOsU+hGm1s2s0+tfzx/dBg8hsUQpdK2ip
 FG5Q==
X-Gm-Message-State: AB4q+uEmwfXzvJ3AQMLk/JTj0Q1IslnVw55X5vDBICbDh3LhPKBGKwnD
 zj8+N+o2S8OHK+MPRSsFpcqjm0xQnU+xMiPAyq8fwwwCE1gTzIJ/HYdRRoRBjjegnSBz3WDl9pK
 +AXx27chP
X-Gm-Gg: AZFdTZfIEQqGz/vbpNV5r4FK9X1+N2AbgpvNsDfSKBrso/s0fQ1ziRW1Th3DFzwcJIU
 sC/4ajTCtEO3d6acN4WcsF7pFpNZu9OX6svsk5uzrXxF1s6TISWXbAhn8BoG9KzMAFuaqa8fTDC
 qHWHz/vxVpqZhcMLdzubUX7UU5zcdNWATdTtef3TydYWpdI/73/9thlScQTDoiEP7q/QU5u/KQn
 jj3PrZGxxxpHoGJPCQ4TyOPIlXfv3Q3eOeq8yZVQyalJGVev3YV0N94yp3jHN5EBw+9WqyfIk0j
 beVsDjGapigznjXb6NocKYArpJJYpQsQgotbrk1EMCK6RkylH2YUvTjwK0UJAY/Hj6cf3vcjk89
 HA2B+gFfBVLQ0fCxpEI9Hc+LZsStOpUULLQOwf7yYwe1IeN9ceNZ3+kq5jWngKOdYK4e08+4BYc
 OQ1WUhm/vjOLlGrtNy04W7Et//2FJpHWe7p+A9Q5zsUFVN9v17RPoFJ7EgMq1oAM/Sgb9ZI07f9
 UWyknHMS+LPzF7sSXoVzRgbKdTD7cs/IycA74+Ot2WPGlb4JI4ijnkUz8uQmJKWwN15fKsczAXK
 OiRoN/lBGJnpUDWDRClGeUD18Bfuona5epTAOU6e9UbmU4CLJewYYmdINsnPYsM9RYRPn3yMi14
 oseUxpVnsKaT+jZhTrOwZ2N/U72p6utXj+L5qoTtfEXUFJbTMTrTuZScQ
X-Received: by 2002:a05:6000:3106:b0:4a7:a8f:527a with SMTP id
 ffacd0b85a97d-4e0427bd9b9mr9037420f8f.7.1796896303469; 
 Thu, 10 Dec 2026 01:51:43 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:7d7e:91ad:a539:deb3?
 (p200300cf572c28007d7e91ada539deb3.dip0.t-ipconnect.de.
 [2003:cf:572c:2800:7d7e:91ad:a539:deb3])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671715sm10995937f8f.27.2026.12.10.01.51.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:51:42 -0800 (PST)
Message-ID: <1f796aedadf5937494cafc227201be5073848f67.camel@amutable.com>
Subject: Re: [PATCH v2] tests/functional/x86_64: fix race in NVMe live
 migration test
From: Alexander Mikhalitsyn <alex@amutable.com>
To: qemu-devel@nongnu.org, peterx@redhat.com, alex.bennee@linaro.org
Cc: =?ISO-8859-1?Q?St=E9phane?= Graber <stgraber@stgraber.org>, Jesper
 Devantier <foss@defmacro.it>, qemu-block@nongnu.org, Zhao Liu
 <zhao1.liu@intel.com>, Fabiano Rosas	 <farosas@suse.de>, Peter Xu
 <peterx@redhat.com>, Keith Busch <kbusch@kernel.org>,  Klaus Jensen
 <its@irrelevant.dk>, Alex =?ISO-8859-1?Q?Benn=E9e?=
 <alex.bennee@linaro.org>, Paolo Bonzini	 <pbonzini@redhat.com>
Date: Thu, 10 Dec 2026 10:51:41 +0100
In-Reply-To: <20261203095327.31399-1-alex@amutable.com>
References: <20261203095327.31399-1-alex@amutable.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=alex@amutable.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear friends,

gentle ping ;-)

On Thu, 2026-12-03 at 10:53 +0100, Alexander Mikhalitsyn wrote:
> This test uses /tmp to hold test_nvme_mig_workload.pid file, which
> is a PID of a "workload" process (producing heavy read I/O).
>=20
> Earlier I did a mistake and forgot to mount /tmp as tmpfs, instead
> /tmp was using the same storage as root-filesystem (which lives on
> NVMe device).
>=20
> The problem here is that for this device we use "snapshot=3Don" mode,
> so after live migration all data that was written on the underlying
> disk is lost. It is not critical for the test itself (because it's
> read-only test by design), but very critical for the test logic
> that uses /tmp to find out the PID of the workload process to kill it
> after live migration. Absence of this file causes test to fail
> spontaneously.
>=20
> Another part of the fix to make test more stable is to set migration
> parameters downtime-limit and max-bandwith explicitly. As Alex
> and Peter has reported only with this change test becomes stable
> enough.
> [ I personally wasn't able to reproduce the problem on my 2 different
> amd64 machines. ]
>=20
> Link:
> https://lore.kernel.org/all/20260921190345.1709227-1-alex.bennee@linaro.o=
rg/
> Reported-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> Tested-by: Peter Xu <peterx@redhat.com>
> Tested-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
> ---
> =C2=A0tests/functional/x86_64/test_nvme_migration.py | 7 +++++++
> =C2=A01 file changed, 7 insertions(+)
>=20
> diff --git a/tests/functional/x86_64/test_nvme_migration.py
> b/tests/functional/x86_64/test_nvme_migration.py
> index 890f0aab6d..a82551309a 100755
> --- a/tests/functional/x86_64/test_nvme_migration.py
> +++ b/tests/functional/x86_64/test_nvme_migration.py
> @@ -75,6 +75,11 @@ def configure_machine(self, vm):
> =C2=A0=C2=A0=C2=A0=C2=A0 def launch_source_vm(self, vm):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 vm.launch()
> =C2=A0
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 vm.cmd('migrate-set-parameter=
s', **{
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 'down=
time-limit': 2000000,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 'max-=
bandwidth': 10 * 1024**3,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 })
> +
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 self.wait_for_console_pa=
ttern('Entering emergency mode.',
> vm)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 prompt =3D '# '
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 self.wait_for_console_pa=
ttern(prompt, vm)
> @@ -94,6 +99,8 @@ def launch_source_vm(self, vm):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 prompt, vm=3Dvm)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 exec_command_and_wait_fo=
r_pattern(self, 'mount -t sysfs
> sysfs /sys',
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 prompt, vm=3Dvm)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 exec_command_and_wait_for_pat=
tern(self, 'mount -t tmpfs
> tmpfs /tmp',
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 prompt, vm=3Dvm)
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # Run workload before mi=
gration to check if it continues
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # to run properly after =
migration.

