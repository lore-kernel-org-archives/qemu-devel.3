Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D117606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=VzAq3u1P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbYfe-0000P7-O0; Thu, 10 Dec 2026 02:34:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbYfV-0000Nw-HA; Thu, 10 Dec 2026 02:34:22 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbYfT-0006pE-CC; Thu, 10 Dec 2026 02:34:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796888040; bh=Iu90BgCL/vR2I0r+qxQPwGqwIlx+8ljyS4lW48aXkbQ=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=VzAq3u1PVbjPXpRUcPwsZjCg4w7YPh7dmeu/j8iy6lrZZdmRRAZJlWx0EXEKsTiqB
 hqvvcLPd/AfUF9yNYug0/xek7/3LZIJhxxAl1Ln+B0jrCP5gvkb62NhMbFHlCQIU4r
 JF2THllWanJ+zDcHS/JrPq04D4wcD8efr/LClBWo=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id E414920EF8;
 Thu, 10 Dec 2026 08:33:59 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id F13D521E6A04; Thu, 10 Dec 2026 08:34:13 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  peter.maydell@linaro.org,
 eric.auger@redhat.com,  eric.auger.pro@gmail.com,
 richard.henderson@linaro.org,  pbonzini@redhat.com,
 philmd@oss.qualcomm.com,  eblake@redhat.com,  zhao1.liu@intel.com,
 cohuck@redhat.com,  skolothumtho@nvidia.com,  mbawa@redhat.com,
 shaju.abraham@nutanix.com,  jsnow@redhat.com,  crosa@redhat.com,
 kvm@vger.kernel.org
Subject: Re: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com> (Khushit
 Shah's message of "Tue, 8 Dec 2026 15:39:15 +0000")
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Date: Thu, 10 Dec 2026 08:34:13 +0100
Message-ID: <87ld5xh9my.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Khushit Shah <khushit.shah@nutanix.com> writes:

> Hi All,
>
> Here is v5 of the RFC for named CPU models on Arm64/KVM.
>
> Based on Eric Auger's customizable host-model series:
> v11: https://lore.kernel.org/qemu-devel/20261203171020.2594683-1-eric.auger@redhat.com/
>
> Previous v4: https://lore.kernel.org/qemu-devel/20260921123249.1708067-1-khushit.shah@nutanix.com/
>
> branch: https://github.com/khushit-shah-nx/qemu/tree/rfc-v5
>
> Background:
> =============================================================
> Currently QEMU only supports -cpu host/max for KVM on Arm64. This blocks
> live migration of VMs between hosts that differ in CPU features.
>
> This RFC proposes hierarchical named models for Arm64 under KVM. A named
> model is a strict contract of the CPU features exposed to the guest, so
> the same model resolves to the same guest-visible ID registers on any
> capable host. Models can be customized further by overriding individual
> ID-register fields (e.g. SYSREG_ID_AA64ISAR0_EL1_SHA1=0).
>
> On top of the models, this series adds the QMP introspection support on
> Arm that the management layer already depends on for x86:
> `query-cpu-definitions` lists the models a host can run and reports
> blockers for the ones it cannot, `query-cpu-model-expansion` resolves a
> model to its full set of properties, and the new `query-cpu-props-info`
> reports the values the host supports for each property. The aim is feature
> parity with x86 so existing tooling can consume Arm named models with
> little change.
>
> TL;DR examples:
> =============================================================
>   # Boot a named model
>   qemu-system-aarch64 -cpu grace-v1 -machine virt,accel=kvm ...

qemu-system-aarch64: unable to find CPU model 'grace-v1'

Do I need an ARM box for this?  Or am I doing something wrong?

[...]

