Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB05606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CgpnAfU8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkv-0003nM-7b; Mon, 21 Dec 2026 06:40:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkm-0003Zr-WE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkl-0001pD-BY
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853230;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=x0o6Qgg+oVvThlu85IeDYe82uadsY9hIi4q/ONB9k5g=;
 b=CgpnAfU8gEz7iiWhfypHBB9q5cOwfqoo1yZ9k3JPcLk2Fx0j0d84W79d/5ifD8yZr7GsT4
 iObOKqFwccmuKYxo8PtBGtSNgJMAUkshjPTWgr+PV5asIIgvi/JX1FmxHTyGuMhtC5FeBn
 r9nRh6mZ0dxva42g00JEpSrfkSEBh1Q=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-517-UwRyA85FNnW0-VtAZ7UPpg-1; Mon,
 21 Dec 2026 11:40:28 +0000
X-MC-Unique: UwRyA85FNnW0-VtAZ7UPpg-1
X-Mimecast-MFC-AGG-ID: UwRyA85FNnW0-VtAZ7UPpg_1797853227
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id ABB1019560A2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:27 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D42711956086; Mon, 21 Dec 2026 11:40:26 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 24/27] hw: mark interfaces secure if used from secure
 s390x machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-25-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-25-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315056.2414377.4534051094353512554.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=329;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=PiFoauHI7aZd/ZDhpNWxvYkFvncg4SHujAVmDVrdUGc=;
 b=kA0DAAoB2ujhCXWWnOUByyZiAGspD+PIjTu/pXsauuPWI944VLUBRh5jQQF9Yjmu+AG3fLFrz
 IkCMwQAAQoAHRYhBIepvZM/h8YG0nb2Ldro4Ql1lpzlBQJrKQ/jAAoJENro4Ql1lpzlIvoP/2wc
 5gSiCZiyG47OAJ+KTUIg6kcONbryBdYgoYlwvvrBrwW4g9Li0TiEiiDg+20NY4UI0JijSdXYAm7
 W4ZR9aoFiUEkja2Mh+vxdjbkUTTYzYrC6FfHZ0zodW6cdFJaQdOmqR6WP9tnBZI/ZzU2+FHdub6
 /8ZXt6WS1ZCENTYhdhBYeCCS02J5wetQTtksFgTCl76fHH0c/j99aURpteHg6vWupV8AaRhZ4IK
 c6z3CWo24TgKFmvv+1txovnN+gs13BNC7TLXfXA2pdJliIdSyAcDBI4WIAnrlKI07pNq2a/wq5n
 9wvx/QN7937vtiisXOHZmbothBw92RB/Cac6LiXTdFDkyJSqRP60+KZ3fvKRrp413j+0OJN41qk
 4wpStq6ttg1lPP1x4eFEA7PjX7pioTTEDjtePXC5yjZ0un1QETt9K90ANIg/E6USqgYEep5Or6G
 9ZT2N1xSDtTU9DW+6NzQ3ryDjpChsyIQYXef9Y8sYzHYrDXEPZVAGkKeGCZjulCAw1SHF6hAcBv
 XhxlKMyGE1BDmIBCMZNZ6QT32MwZdZkf5GDd3vTNS6bggQGm9MnBPj+GyhUyooz316iSfzN6BWv
 H9rkJykaTFI/GooV2RTS/EEsKzFqMKoSm1ZTZoXUQCuHdOKNzU6nhDix0BIbz6UUo4IwULZO6G9
 59Og1
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:17:01 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> If a device is declared as secure and it implements an interface
> that interface type should be considered secure too.

Acked-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


