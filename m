Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FFA606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=IqO8JDhU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=QSwj6iPhx6J/ewXPsnlBiOTEQt1rb7dXj4kMxO6bd1U=; b=IqO8JDhU0DYD1V3JZkUEUF
	Je+WywQ2RvHcWSgk5+oaLz4DzbDOdG6WcSTHRM8AARahce+wDCxOY8M4l/vaii0TPw+Ii26hNuILC
	mApFWU4jvdhdn9GjTK+8uwjJdJwwZDezMjWTsNfN9Q8gaeFne2heDCYhZMmKZ2TuP+NdJpKARrLdn
	v7miWnJSOIt3tTAu9wTGlADFdaDd3N6bMjNnW1maFCuMWB4MWcnQdftmYQAO0IKfN0j2QAMKnCzkh
	EIHko2/haORhUirxWVMhXx2cnIFpKWJPauPFYkfWZjc26M+dVueJ4R0Gz3tRdTJ3J0ifKFh7Qkvtm
	Le7arf0G/gTg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMIA-0003n9-93; Wed, 09 Dec 2026 13:21:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHy-0003i8-Gy
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:14 -0500
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHw-0003nR-Ri
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:14 -0500
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so6424765e9.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840471; x=1797445271;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QSwj6iPhx6J/ewXPsnlBiOTEQt1rb7dXj4kMxO6bd1U=;
 b=BK/3Fu0Mtcjycv4fpt8Gxf+OkOcl/eGGpLDaUR7+O6ttu9AQbbl8JFba3sR7r/j4i4
 HpFuBXislNl1rKeUNBrNg/wEJMO4PsESzDJE/USLAoNHxjpgxBNYq2lsfv+dRD+1a6St
 zYsLKIMs6G5tbTYPeAfYuU9tDuenmqkaL2mmCOrh1TuBFB1F5PbfcKDjelp84fD2LD28
 yf7yTuSvuaEzdTyuCZNvlI54wNkdFhqmWD6Q5ZDUohgMm91yEgZB60tfXHk+51JLrmSo
 ff1lKtiXWEL9GPe8+bh1hj4hGltSqqSskrtJ/s2topAcLuAkErbvRitJI5CkflNI9AfO
 XVIg==
X-Forwarded-Encrypted: i=1;
 AL+hErGluG1G5YuDzT6Mu5eoxwxeho7VoKILvgCMQ2WYB30wZ4qrQdihJTIOESORUHh6XEBOY7KSu8UH3qpw@nongnu.org
X-Gm-Message-State: APuU4Z9wBA3jEa9KTOWPoWGllt0WJNEjfCrzHo7tNZJYtljTikKPSk2M
 ECiABe4BA3PbMqYhLvEj02tCCOSG8eGfcUrwXMmj2g6ttxMigUQQ0jDA
X-Gm-Gg: AZFdTZcF1VfQIeZOL5oLYZWdBS/T5BrLXQ03bY6f4V+1ZxZfSxqh0r1GDN7Dejeft1k
 TvhFHGbV9unb0qmnZ5hg5jy2Ex7NXjtlSBG1tkPo+FPYpSvTiXAo26FGG05YqAv+R5YiBCabVyC
 +u8WcBZ11I5YM4+vbXRWrN2SAQdtrGxAKAqVEB7tqDFJxzEsrQOTGS5v10JNpc2NFvJYMB75sJs
 xnvGZ76onKvEPDl7VZy4DzRj0xZJQryWrVin9r3wWi6jP8OkQEAlFE1Et/NlqchNLAm+aJWbDkG
 AnPvnHJ5+fy9RbRnDMitjHf8c/1bL22SJDuJfkX9nbsOATpjqZEvdh3y3c+T0LxDQmRYs90d9Tw
 9s5hEGdvWM/r60tqaFldOifVxu0GTMVdF+QN9wEX33YYKVYTiv/hB43XkdCxhmzrcEiTxjJMwvb
 VuJlSC8I/u6gt8NPz2OWWHzvPw0g9mp2EDnvdZO1zFc6RSCJo3G3U4sChw0JhO+bZEd50d6coA1
 VBK+QENhF/tp6UI58NNpM2jbyguB97tv4ppIvoriLeHEEzpu+WuQbn6SI82lE0CeYKxOqtO2jPI
 vpDygvn7Bb+6wLtPee+JiE7C15ueijqekyZVzYVaNEdbGE3qrjvKrpe2xsvUyiQ=
X-Received: by 2002:a05:600c:4747:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bc0ed3e106mr77511565e9.35.1796840471053; 
 Wed, 09 Dec 2026 10:21:11 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1608sm7818082f8f.40.2026.12.09.10.21.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:10 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 12/27] hw/gpio/pca9552.c: remove has_led_support from
 PCA95xxClass
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534846000.40792.22@free.fr>
In-Reply-To: <20261208170322.2021845-13-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-13-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.44; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f44.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
Reply-to:  Emmanuel Blot <emmanuel.blot@free.fr>
From:  Emmanuel Blot via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:09 +0000, Mark Cave-Ayland wrote:
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>

nit: maybe add to the commit message body that has_led_support has been
replaced and is no longer used?

Emmanuel.

