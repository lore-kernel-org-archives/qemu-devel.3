Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A94606A339
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YApIqyxE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVqw-0004fX-2R; Fri, 18 Dec 2026 06:10:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVqt-0004d2-Il
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVqr-0005bQ-K5
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592215;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=asrzZ19yJWUTu9TTUMPxT8gKZ+w8eFiZId62jhtNfZI=;
 b=YApIqyxEEKro119MVh86SBAvh49ef1d3AxeMMyQ6znepXztp1sagjEOBrEmisuXR+EpMbn
 bddDU6gOgsj09EN+hhT92+MCc85zHYBAyXlVwPFEYXGeo1Poawff767YrBImgaXxjeWtv7
 VcVEZVu3aKpFOwTVwRvMyHREwGy/3e4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-448-IGCuvTojO6WLd5knGKD2Ug-1; Fri,
 18 Dec 2026 11:10:13 +0000
X-MC-Unique: IGCuvTojO6WLd5knGKD2Ug-1
X-Mimecast-MFC-AGG-ID: IGCuvTojO6WLd5knGKD2Ug_1797592212
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0B24E195608B; Fri, 18 Dec 2026 11:10:12 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 11A6D1956086; Fri, 18 Dec 2026 11:10:10 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 06/16] qapi/net: add NetdevUserHostFwd types for
 user mode host forwarding
From: marcandre.lureau@redhat.com
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 marcandre.lureau@redhat.com
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-6-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-6-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220024.1359500.3494311885797609097.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=981;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=DKxzlMZZsV0cpGyHpRP0mhLnJ9DXMxhz4+iSnxkWOUE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSLJDnrrcQj3A7s7YmhBsp25bEBjUIE9zgBl
 kwNz2j63GOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUiwAKCRDa6OEJdZac
 5effEACmbza3eWW6qtIF/WtPKChwstb+RY/ivcBMyDDWkyhBA6d0H8vBE2Lio3mn4NyQ+7hwiRo
 TVSX6LcXHZ3Kc1qJzn7RR4WLxc3PBOPKAkct5vCaCL5nU4X5qzXGzDoqAcpO+jneWAlsnl7d6wM
 p9NlzLQoeK4XMCgAqqXg+ahwHW9QhqPJSm2eMWIS6gHXOimmB82Vl5VoHUYq89jis9UqmkWcXsW
 EnyvzC6v/f4F67UStrGis7qM6nBz6OCIcosDIkUeDGZ/D9njewaygNYcBwFVVR+PEg8UlsKwUtE
 mP8hvb/La82K8xKz8xzNLhb428ufIZMmQsiTUGssMjL+6ix5pC3hQmH6gsuiNQVrmmJID95SImU
 d/AVEnGJJs7Pd2dNGCiCZGq1QPeSifkatFIKFfTJ2Li+qaOUz1LzKM/aQL6nss2h6nTl3TT/M38
 TsDS5Irw8ItXC6MdBMoqS2Bw0Vtjpj2tRSUh6H3N6+TM5SI0kKdU0imr+malwmhaoWFTpvj51BL
 5yT7YQlHKClGfn33cuaJjCv0tEXkX/owqfnPgxwIt4yXOSyzo1QzjGOdqzp2LGFLBJvPxlAErwQ
 yRg7FiCy3JrnSlkKdvTAqYYjQ0d511ziXkbVQIAyQwzvIGcHmUxoVapFx+SvOQlw1NgraUd5hoQ
 Al0oEITeWZiImAw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:51:35 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> Host forwarding rules are only available as strings ("hostfwd" option,
> "hostfwd_add" HMP command), which the QAPI schema itself calls a no-no
> for QMP. Add NetdevUserHostFwd as their structured form: a protocol, the
> host address to bind to and the guest address to forward to. Users
> follow in later patches.
> 
> The host side reuses SocketAddress, like NetdevStreamOptions does;
> only inet with numeric host and port, and unix with tcp, are supported.
> The guest side reuses InetSocketAddressBase: the extra members of
> InetSocketAddress control host socket setup and are meaningless inside
> the slirp network. An empty guest host means the first DHCP address,
> like an omitted guest address on the command line.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


