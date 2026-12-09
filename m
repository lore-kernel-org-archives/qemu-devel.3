Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF763606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N4/qgdzo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGou-0006kq-9X; Wed, 09 Dec 2026 07:30:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbGos-0006kV-GV
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:30:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbGoq-0007Uv-U6
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:30:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796819448;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=YQRDMXnlTdgsG/6anOreLCTXcU0IncgltrdXwwvpCm0=;
 b=N4/qgdzoxYC+6jkwJMUZclVszh2lDVxWuLm9RXN9Fi9awJ0yPdvvcBdleMxgumg88ImiDR
 lnynIf/gkQJw9zHeYd+Vf4jDcgb6hGXFdFE0gLes8bsHMPfDkCxRhTkn0+83DxSbyhH4L0
 PxBz5SiRW1m7nf+xdWoI3Maj2hgo2hU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-149-BXWiHFZBMh6GbzNFsUqiAw-1; Wed,
 9 Dec 2026 12:30:42 +0000
X-MC-Unique: BXWiHFZBMh6GbzNFsUqiAw-1
X-Mimecast-MFC-AGG-ID: BXWiHFZBMh6GbzNFsUqiAw_1796819441
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D3D7B19DDBD2; Wed,  9 Dec 2026 12:30:40 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 269BD19560B6; Wed,  9 Dec 2026 12:30:39 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH for-12.0 v3 3/5] linux-user: let targets add notes to
 core dumps
From: marcandre.lureau@redhat.com
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Ani Sinha <anisinha@redhat.com>, Laurent Vivier <laurent@vivier.eu>, 
 Helge Deller <deller@gmx.de>
In-Reply-To: <20261129171509.686114-4-brian.cain@oss.qualcomm.com>
References: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
 <20261129171509.686114-4-brian.cain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:30:28 +0400
Message-Id: <179681942849.1933214.9109001832721212632.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=557;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=q136wSH1A/pzjewXEzIt692ZJEsYf5uEsJlCZ8Uq8uo=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGUnmji+U4JY+CUs+d3OtiPjZLj/L+fnZEBAuS
 uH7kBOV8CKJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxlJ5gAKCRDa6OEJdZac
 5QGpD/4vJ4DiRj/7c40F/28Ak5u8Xx94Wr088ffOdKKK/bp8Sf7B30M6+XNhdHXUnmAaw8e3Rf+
 AUf+Ao1xv4iJ9NXf04406DwA1iWJdpJW7uXMQYa6aauNqjFhN4JqSnhPQaltucYkt5hHsWavAqg
 m7hFyYNUSsJv3fL95IT4CB6sNu++UzFj+bInZhtBqmlzwNSwyOGUKreLjgARcGjJ6kN9zliVE0Q
 Iz/VW969ebUX+5NV8u0DM8Mntcn8kxshlXU9fg9CmEM0qFEmemoD03+GEtuMJPYUs3SasVIN3Bm
 J0KCnCgQejcO5eRsjyBZ1pOFOsu/oB6+Ftgn5t/dpdtZh02botai/mNYlxKgPVbWknxs+l0D4Op
 /5bVnlA5MGbzyuUYYcNsfcb8aIVqhSZs4CKCvCnYvlAqKg4lreM8uxpNqeAkXHwzUPHGQH+RVhP
 Kxn8Y5nzB1bbAqX19vYWhNLyFTtM1n9ogks7qou27GzpQzD0vubwSDnEhfnlgFjA+0BJZxWvVWh
 iJQemCuBrNIN3hfgCIC978tmQsUMzlxMUdVEbUq1ukjXmJIMmR3nItcij97XaJ3ijFceo1cQGiy
 +l8ojDHaUeLdtOIQjqPzuGOorxCTLSmDtTTOV8iz4INo4INgh0sDG0Vyrnhgt0LxLny/kFxt+Cx
 FSgE6qUVh8khBTg==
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

On Sun, 29 Nov 2026 09:15:07 -0800, Brian Cain <brian.cain@oss.qualcomm.com> wrote:
> The linux-user core writer only emits NT_PRSTATUS and, for some targets,
> NT_FPREGSET for each thread.  Targets with additional architectural
> state, such as vector coprocessor registers, have no way to include it.
> 
> Add an optional HAVE_ELF_CORE_EXTRA_NOTES hook.  This will be leveraged by
> hexagon in following commits.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


