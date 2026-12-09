Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4034C606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yg4hPI8c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGoo-0006jh-AW; Wed, 09 Dec 2026 07:30:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbGom-0006jE-MG
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:30:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbGol-0007UO-3l
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:30:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796819443;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fZb1uwVzdtTPho3ogNDQAAcaTii+hz4V8VMOsCe5oF8=;
 b=Yg4hPI8cA4CH26c6C9+tdVqOS7rE90qtwG1XIp1Pk+ObnENi7Jhdo52OqLAUBCQP9dD+UQ
 JwV3qBsWPfivL1W1+eZ+BkzfVfi7ACTbQnN1dJMQbyzbohK4432X+2kZBrSLS96UmUKYVp
 0MJaLH8EewB+I5dvLDuc7gPXpcuPZLQ=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-341-LwTvCF6bMNmPFAArODrZDw-1; Wed,
 9 Dec 2026 12:30:37 +0000
X-MC-Unique: LwTvCF6bMNmPFAArODrZDw-1
X-Mimecast-MFC-AGG-ID: LwTvCF6bMNmPFAArODrZDw_1796819434
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3BBBA1993DF7; Wed,  9 Dec 2026 12:30:34 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 07F6A19560B1; Wed,  9 Dec 2026 12:30:32 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH for-12.0 v3 1/5] dump: fix e_ehsize in ELF core headers
From: marcandre.lureau@redhat.com
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Ani Sinha <anisinha@redhat.com>, Laurent Vivier <laurent@vivier.eu>, 
 Helge Deller <deller@gmx.de>
In-Reply-To: <20261129171509.686114-2-brian.cain@oss.qualcomm.com>
References: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
 <20261129171509.686114-2-brian.cain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:30:28 +0400
Message-Id: <179681942846.1933214.13765336825277389360.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=414;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=Kqwp6C/3mccMMnBeqX8MyPKByiC9m675eIjBUTtB0NE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGUnlZVN1Jiq4M8euo0YBBLq/9YOhKpSO3thTN
 5NSMzgmG82JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxlJ5QAKCRDa6OEJdZac
 5RdpD/4i3vmK4tWgkORv+SFVqlUJ/AGS0Q3pWT3VkIJOYswSn02q0V0Zhgfd6PQcHavmojiyPsE
 qtgLTKoOjIl7G/EOoUTc2EKxEaXCbiCFI2fouCaaVkLqT/d2L7TuxExoaaErQBhP78+URGBp9mV
 ghn5puUKVoFWDwnZS+X/j9b0KdfdBHXmPrwCL7IQOTUSd7GlZ+CG4QUOgT87FIIUL8WudCRbkc6
 00rmbwO+LQ5OxCRkzaIbq/ZebikPe+hPMtxPor9JzVODiPfFZGJFPF9YVHA7p1Sln+O2Tj/O7Pv
 5dZ/Kghp7STWLPK/VNJytzfttXbK7pxfnBFHLQpGp0uhLz+Ro9dCBeHSAnhC0dUkL48H53IRnQX
 kfKFAQa/rm4Wrxdb5YNfBImGbxS7O+k22yQC9JvBHN1FuKUS/maHR51EGp2fbQlcmcE1ZVyjJJr
 M9SbIcUtZ1XjSnxFjBP553cp7wH6Py67dGCkoXy/ywSG7kHLa3vY/LrDqGWDL8FR+MuQcqp4p/P
 //n8EQO3gnn4s2JQlK1OjEMfME5PHHjHxl3XPGyG1On/proV3ow+cExqLO+tcL26YLz00kNBZp6
 gOGj6xgVhzvmWL6xXbrAcg2lU9y/zNXlhwwt26YrdHDWolmd+6T3dNe1nNoI+UHu24glgSvDEnC
 Tm/oFd9mXSsdomg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 09:15:05 -0800, Brian Cain <brian.cain@oss.qualcomm.com> wrote:
> prepare_elf{32,64}_header() used the wrong size for the elf_header.
> 
> e_ehsize field reads 8 on a typical host instead of 52/64 for ELF32,64.
> 
> Use sizeof(*elf_header) instead.
> 
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


