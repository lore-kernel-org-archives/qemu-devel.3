Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A96606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=eQBuFpn7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=lBwlCj8H4nk/fuMDag5TRbVRoxR5LxbJedqawXu4Os8=; b=eQBuFpn7+I2+QcVMzkeH/a
	Suhnn2jjAWZR0gpw9PeDlgIUN4tnvtvvntsAfXXFxiaVqQvxNR2NngiE0g9rvSxWgwrmke5634gEn
	WE933zch0Zn14qYmSsMyRWV8ejlWjKO+kSQ5vRw5PYLFaE8TxLsobGxX+Ddw2bReXH5h6ntx6PQ0c
	uu/+VqDLyE3XIoDAxUzjf48BPxqqUADhC059hE72a90e5jtGw9lkJcr3UIxK2Ft81Xu4jOhgSd2Ge
	qDXjU8su7BX35PzlNS6L3U+n3MpgSRwzmkHmD6ECclDpBLcFKjt78K7DRZvMCM6unQKD9WfMDxyot
	e54zc4i54HcA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMJ7-0004ZE-V6; Wed, 09 Dec 2026 13:22:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI7-0003nc-Js
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:34 -0500
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI4-0004IG-9m
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:22 -0500
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo105996f8f.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840478; x=1797445278;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lBwlCj8H4nk/fuMDag5TRbVRoxR5LxbJedqawXu4Os8=;
 b=o3S6yD2TUOe3z2C2vqixH6Bghu7Ze5qDzwaEJBJp6ujD9MHuwRDjMuvB/j2/xW1PPp
 ewIO55Wskuz20fWbZktcYVXU788uBcBkRmne7ZdYxCmqzTS0zFVsq2Uqp+8d5og3+kv0
 GaUrWh1wigZWVhjOqZ3fAL9plEt9sXdHZQ1Ykv6Piwt0ndzCYlJzJFmj3t+Q1rCDXVdd
 uXu4QUu+aW6r0On6pqynwsWFY8Bn0KYQqbtb3lq8zhilxU6DAfDRTwe05iO36giP31uT
 bzUv7qdxQSYdiF1t1bdjiTlljPa5N2hQ1C2KOBqnk+pZ5Zg0+4Z2PRMBk+L1oZPzXvn7
 I4ug==
X-Forwarded-Encrypted: i=1;
 AL+hErGBAYB8RCF3zfvqD65tKtWbihDxKFVFYw1o+kqMaQ9z4HklUlwPm08in3+JzB9Kp41FqvN94/UprYIe@nongnu.org
X-Gm-Message-State: AB4q+uFGsPJj4y54Znqjv/+3kdUdcM1McSzJZmm4J2NwuYy77bDf2D7+
 TFxUf1pFq2jouhzXCY+zccrd/2hYIJHzpHtyQtf/PyifhERMq57zWdCN
X-Gm-Gg: AZFdTZeLDaMh1m6vOHpIj4WcT9n5KliqLNGx7/mSZ2awxP+A+1N1wefhRGEQzO77VkF
 WwY/giaw3UH17ZSUOtClgVeIv476ywbLNREtRsU37QZp4gw//DQiPGvKlBvxZQPS7TgmJB1LU0e
 kYDnk7actUMF4JbaDU7pavgXfn9yFj6OiAlfsMSrSkJNylnSSOyO+pNvNYWQivirNbhsMiOsx1d
 bIxeGf3XfHrSw2urYzPIee0GYWGginBGm+z9O1ac3N2PH4CZVRTmVgKZBSLN0Qqenzcx+AAepUG
 73DISoDUCQCN9XaHmTdT7Ck3fArDOiy1Ix8Rqp2HoX6gr+xUv/WeCdGe92c34sdZlvJfCOAD94g
 89BPZXRxpHulmrcFOS01E7fQLZRnm0hiMc7FcYXyPLcX8LXMhVPKDpjdxGZqdgehRBFTzbGUZmf
 CVCAEODVlIvjDXcEHiN/2rPZBeeUIOyzqLvs3Y3JKqJESwkRUi18Oz1xB8hewV+LrhQmpJ7zwO+
 IAqSZGIweXaLcRynv1AJfBkgmey7bHHO+jxyFuJkR02M4lUwmVEVUPpr97bZ/ZJ3agS6u4Ry2+3
 5vWOlIxhSvvq+JIRCh8qIWYv+gW/O12Kb+cH7LbTWqOlH2YJJ2PTXdm5o4EGkfU=
X-Received: by 2002:a05:6000:480e:b0:4b8:6c3e:95f5 with SMTP id
 ffacd0b85a97d-4e1bae15856mr490722f8f.30.1796840478285; 
 Wed, 09 Dec 2026 10:21:18 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e1c18ddc47sm349377f8f.11.2026.12.09.10.21.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:17 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 27/27] hw/gpio/pca9552.c: rename to pca95xx.c
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.536081000.40792.29@free.fr>
In-Reply-To: <20261208170322.2021845-28-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-28-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.43; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f43.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
Reply-to:  Emmanuel Blot <emmanuel.blot@free.fr>
From:  Emmanuel Blot via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:24 +0000, Mark Cave-Ayland wrote:
> Update the filename and its associated include files to reflect the updated
> nomenclature as well as the entry in MAINTAINERS.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca95xx.h
> similarity index 100%
> rename from include/hw/gpio/pca9552.h
> rename to include/hw/gpio/pca95xx.h

The header file is renamed but its guard is not (HW_GPIO_PCA9552_H).

> diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca95xx_regs.h
> similarity index 100%
> rename from include/hw/gpio/pca9552_regs.h
> rename to include/hw/gpio/pca95xx_regs.h

Same here: the guard is still PCA9552_REGS_H. It would be better as
HW_GPIO_PCA95XX_REGS_H

The hw/gpio/trace-events file section comment has not been renamed.

Emmanuel.

