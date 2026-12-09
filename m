Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68FE606A334
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K1tV7tJX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGop-0006jr-Us; Wed, 09 Dec 2026 07:30:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbGoo-0006ji-Gd
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:30:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbGon-0007UV-5g
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:30:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796819445;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=btHKDL41M3ePbSC0Sey/f5x0uKO0I/TU63CpGydpErg=;
 b=K1tV7tJX7wHTKDFNpO2f+2N99yk9eISUGZciNt7RkXKqjsod5OPrm98e/MZFs11E13tPkG
 JTvHU8lio5rwfYCd5PbgM4fqatZ+FEZs2b+WVUEnkB4Z9+8hOq1zqQyTD7frrOcVNPIRT2
 J8kX7y175FPzizz8n3cvEMkpqwJc4cg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-100-K7crM7yYP0GvsrDXj3o_JA-1; Wed,
 9 Dec 2026 12:30:39 +0000
X-MC-Unique: K7crM7yYP0GvsrDXj3o_JA-1
X-Mimecast-MFC-AGG-ID: K7crM7yYP0GvsrDXj3o_JA_1796819437
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7F586190EFD7; Wed,  9 Dec 2026 12:30:37 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5923A18002B6; Wed,  9 Dec 2026 12:30:35 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH for-12.0 v3 2/5] dump: let targets set e_flags in the
 ELF core header
From: marcandre.lureau@redhat.com
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Ani Sinha <anisinha@redhat.com>, Laurent Vivier <laurent@vivier.eu>, 
 Helge Deller <deller@gmx.de>
In-Reply-To: <20261129171509.686114-3-brian.cain@oss.qualcomm.com>
References: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
 <20261129171509.686114-3-brian.cain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:30:28 +0400
Message-Id: <179681942848.1933214.1449618140374590710.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=410;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=a61PW6x9all6hekcM5FMZYnCXjdPnmlAINFKahNlWcg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGUnm10y2kWL8VYH8PlT1Rdqw6d1EchHYWC3wI
 Eq62RxZL0iJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxlJ5gAKCRDa6OEJdZac
 5eTWEACzsfQ5/QGLAg79EHJqFgKkjJxhR5q69ExEW9obUumaIiDg9E3nCx1pMioxDMt5Iy5ooa9
 Ci+1lOevJC6648SJpP1gAlIQ5y+7mqox6wD5E6vJzMG0IcvltMFVfxYiYvVFXg+hBva1WbnAIqF
 kt8PPrmfua+d0MW2fCFwjjPtmjsXswp9um/XqZJbF76BkQqo9U4myP/aknVyC4OmXdvWHN1GZEx
 vRdWFiL+54k7A37CfGzPQsh7pq3AG5/imqC9X6JGRfGp49HnuP1P/KjKI+0EG+WoNUI+Wopw3Of
 KSRNqZcOIBY7+RLRr0SR2IqK5FY9Tmgb8Yy454N8gwgD2D2RFLKW9CGknqPr0l6TkUpQeocRNyl
 2wanaQNzG6jZ9rXsxiLKa3kSCvYhzHpiyOzdTF5ev7SqfYAt0LXYschmkEXfJj40EQV/flVKG+u
 4miyRSj1OPaQA6ibU5uw2UrE2WiAqhQQ8CbBbZ51NJ3S93530KauTHqMP2b66VKnoKk5DVrM70x
 UYflFl4UeRMVuKZasnDJHnyAsVkayXdBffYI5PAORx+7RAfPPU4Aeig8y2SczjMIJspdRTnlwGA
 GdQOpHDbZNczf6VmOxhQC+dHuEFFnoApYJ1DIl8xRA8FgTk6fYJxBv9Jo0rqU2uHsczVI83kz44
 RTnUj1c/uEY5HBg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

On Sun, 29 Nov 2026 09:15:06 -0800, Brian Cain <brian.cain@oss.qualcomm.com> wrote:
> Some targets encode machine details in the ELF header e_flags field,
> hexagon for example includs the ISA version.
> 
> Add a d_flags member to ArchDumpInfo and emit it in the ELF{32,64} headers.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


