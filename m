Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CA9606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=wnUVxpuq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=aMWI3sz3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:In-Reply-To:MIME-Version:References:Subject:To:
	Date; bh=pIXLPxn5HajxidEOMY1Gt+x3yGTPdjI/po3vPH4Gb5I=; b=wnUVxpuqg4c7qatJqHyf
	9IVQGrcWAUyLi0K5Lk9F60WFPrEPRlvoS2MtdhpChPDpUg8wJ4Md2HuMcb46CNHo7s5yMIJQsvuX0
	p/w9obn+M0ibE3YsRfTuIC73oVe2XL5Hv63hZFdjvu5hYSjWD4GSLjClHMqyC4dQU2GgE1IEonOKJ
	P3kewslFtYfEScqqz5kTBOQi8spM1TdTM1C02nzcxX6LCsgMocOgH5fI3LtX+IKD/ruBu+qH18CdW
	d51xU8EvynN4lD+TU6XbgSlKubteZ1dpJRm+6cNULJ9v2F+Kye31RqQYoYBLAdaybTofk+/Rtw3oE
	iHxfZU0VHv6y2w==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbW7Y-0006Xw-5j; Wed, 09 Dec 2026 23:51:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <enju.kohei@fujitsu.com>)
 id 1xbW7V-0006XM-L1; Wed, 09 Dec 2026 23:51:05 -0500
Received: from esa4.hc1455-7.c3s2.iphmx.com ([68.232.139.117])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <enju.kohei@fujitsu.com>)
 id 1xbW7U-0003WO-3p; Wed, 09 Dec 2026 23:51:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
 t=1796878263; x=1828414263;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=xLmrszLNi+oRCXlAD8TXsAXXyFW/3iLwrUxUXCSx3DQ=;
 b=aMWI3sz3mP2aTSjZRUu8pMbC76y0r1JCyMx8CepBSyEfLyIkC1N6u1xA
 Luw5HhKqaHBvm+hWSkAGZqAbD/eGGgzYFXYtFsRNb88DfsVYEdsZxFzs/
 49UxXZH7+2XbmkYpPTBPqbvMX5QQ5INt71K6YgCowcXO8i0UFhxVH6Efj
 006FWUznRyHLWik16mcE0td60g54UTEnYe9aYlRd/vzS6SksNf+q6Fcvm
 iSqNAn/VLdYlSMmuHyW/mNWLPfRpZ3vtoY2SMokyQ+U/18kdGJ5dPfBXO
 CFXqqEQqPBo/NnhcZQb2q9aRJxup67KHdn79G8FIFuYyKV4xfum9GW70C w==;
X-CSE-ConnectionGUID: c3L12mxpTOSuI6ZRN+jwOA==
X-CSE-MsgGUID: akzp7sJER/qS391tox24PQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="264434541"
X-IronPort-AV: E=Sophos;i="6.29,89,1794841200"; d="scan'208";a="264434541"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
 by esa4.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 13:50:59 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 8830D1000342;
 Thu, 10 Dec 2026 04:50:59 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id 4383F100085F;
 Thu, 10 Dec 2026 04:50:59 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.223.187])
 by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id 02B4A1001757;
 Thu, 10 Dec 2026 04:50:53 +0000 (UTC)
Date: Thu, 10 Dec 2026 13:50:51 +0900
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: berrange@redhat.com, kchamart@redhat.com, 
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org, mst@redhat.com,
 cohuck@redhat.com, 
 pbonzini@redhat.com, eblake@redhat.com, armbru@redhat.com, 
 lorenzo.pieralisi@linaro.org, gshan@redhat.com, michael.roth@amd.com,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org, kvm@vger.kernel.org
Subject: Re: [PATCH v7 14/24] target/arm/cpu: Don't adjust virtual counter
 for Realms
Message-ID: <axouo0DNujlCJTQ5@FCCLS0092175.localdomain>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
 <20261209201627.358877-15-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209201627.358877-15-mathieu.poirier@linaro.org>
Received-SPF: pass client-ip=68.232.139.117;
 envelope-from=enju.kohei@fujitsu.com; helo=esa4.hc1455-7.c3s2.iphmx.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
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
Reply-to:  Kohei Enju <enju.kohei@fujitsu.com>
From:  Kohei Enju via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mathieu,

On 12/09 14:16, Mathieu Poirier wrote:
> [...]
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index 572d0e294b1c..a292e6e96f87 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -584,7 +584,22 @@ static bool kvm_no_adjvtime_get(Object *obj, Error **errp)
>  
>  static void kvm_no_adjvtime_set(Object *obj, bool value, Error **errp)
>  {
> -    ARM_CPU(obj)->kvm_adjvtime = !value;
> +    MachineState *ms = MACHINE(qdev_get_machine());
> +
> +    if (!ms->cgs) {
> +        ARM_CPU(obj)->kvm_adjvtime = !value;
> +    }
> +
> +    /*
> +     * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM, no need
> +     * to take care of it.
> +     */
> +    if (!value) {

Should this be else if (!value)? As written, setting kvm-no-adjvtime=off
without CGS enables the adjustment but still reports that it is being
disabled.

Thanks,
Kohei

> +        error_report("Adjustement of the virtual counter is "
> +                     "incompatible with '--object rme-guest', disabling.");
> +    }
> +
> +    return;
>  }

