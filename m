Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC72606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GY65t1Kl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVs6-0005gO-OA; Fri, 18 Dec 2026 06:11:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrU-0005KN-8d
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrS-0005O1-Qg
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592254;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=uAgW0qQHGJPdQe6e7NnIw6+yJSLpN6unEY53RCD5bzI=;
 b=GY65t1KlM6+qviysl5MLszg4djVSMCA3gXcNDefSodEPR+9YtnGDeFzmxUByNxBg1KSxFz
 TmZPyyhATqLAxwH4AyUc57c50Tw+hoyLieqX/PJrC7HYJgYxfrrIVywLPTwB9sJRBkwxFr
 mS4yV5DFnmY1EGP0o8w1l4nliVcTIbU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-693-0nVfFgoWNj-1LJjClkJwnw-1; Fri,
 18 Dec 2026 11:10:50 +0000
X-MC-Unique: 0nVfFgoWNj-1LJjClkJwnw-1
X-Mimecast-MFC-AGG-ID: 0nVfFgoWNj-1LJjClkJwnw_1797592248
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C291D19560B9; Fri, 18 Dec 2026 11:10:48 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A875030000E7; Fri, 18 Dec 2026 11:10:47 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 16/16] tests/functional: test the
 netdev-user-hostfwd QMP commands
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
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-16-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-16-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220036.1359500.10647283438068550931.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=631;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=nJKqjc/HBsFw4cwBQAKzp+9pzwBqtruaO/5yIlEPdo0=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSMDMhmsM0KCUBG6XehGJInnVXXboFmaFx1g
 b6TlsT0H82JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUjAAKCRDa6OEJdZac
 5UTMD/9o1ydt4mpohrBdjENZ/0EvHsQYuwedfmxRChABARiTI4Wt4+P4VeTvA6VaHJ8453rgdqH
 ZDwMOzOr11qCbxYHJs/pki0QyGDBFaSodXVhouMErsP1eynkVdH8zIIlZWgJpZr+hU932MVogIG
 8sPmHTB8wsIXUG7jJe4feTrXi8gWNMbpO5425rEDLrxR7PzsNsCrxZAiWP53D3Eqm6/rFIB6+E3
 FHiigHgYWYmqDAHnhDTFSdCX8X7yeE3Wcihw1/E+xMfHiCSLvFyVA9e0hBfRyBuDFSzv1TmiLjq
 lpmtRMSuzpTLROLMx6LhX4k4yipQdZ9yFUAxoN5ypTXXs3U466oAPCOVuEIeuokA/Ghx8wot+JE
 yjrxWBm1JvZvmMI9xyIKbiNwJ7j5Aj2m9phXickCG/jjmd1D38I2gBKi22U6+5Uw2QL4OzqAV+z
 3VrYF2ge99MdIjhWcZymxvt89jeq8is/96ArgnyavEM8bu6DZ7w/EQ/yx7XfI70zh9/rKuaQV9R
 FSNOwPrlsBPnQoLZrQ8hVJp5RKYO9oOfS7P+NBo1IOE8pXOhzfacdT1eIc9tcroow9kOU2CnBLm
 XqHhnx79ogv5WUKHtl3fcM1jRFgg6gJ572uka2XZDFGPwoSESWKB7kNcueM7IbxSYVSvUw3x4Yo
 A+IKu8IAvbULSAw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:51:45 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> Check that query-netdev-user-hostfwd reports the host forwarding rules
> from the command line with the effective host port, that rules can be
> added and removed with netdev-user-hostfwd-add and
> netdev-user-hostfwd-remove, that netdev-user-hostfwd-add returns the
> rule as added, and that invalid rules, unsupported parts of
> SocketAddress and invalid netdev ids are rejected.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


