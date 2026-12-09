Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32F2606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SMIgknQ5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3X-0005qg-KC; Wed, 09 Dec 2026 02:25:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3U-0005n6-Vf
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3T-0003z1-AT
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801135;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=X2VjhRpi6MTNxBJLIgQfDj8YGByG76ZNfapbeqJtv+s=;
 b=SMIgknQ5KkMmG/1v00Mg0Of0vsC1+z9W8x/OlHIAsz/vT1vE+Bq20F9CjN5xSHiJkwLlhQ
 m0fCNbRkPr38NWT/e7HGENjCNZlrw19VAZniP0ecyISaT0QnzrtVueLLD/LMMdRJBQLOmc
 M1fEJWCL+Kw7rdSMjYK7vqJA+7kZXF4=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-692-UjtbtLLNPtuGIriiMzNZWw-1; Wed,
 9 Dec 2026 07:25:30 +0000
X-MC-Unique: UjtbtLLNPtuGIriiMzNZWw-1
X-Mimecast-MFC-AGG-ID: UjtbtLLNPtuGIriiMzNZWw_1796801129
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5F2951800373; Wed,  9 Dec 2026 07:25:29 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 771C6B9E; Wed,  9 Dec 2026 07:25:28 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 11/16] net/slirp: add query-netdev-user-hostfwd QMP command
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-11-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-11-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108676.1222164.164333057471442535.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3217;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=wUdxtkxh4lLFtd7funMpsD402B08F3q1bkfOMr4x7xM=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJC4HQWgwHUD//3fiqjEoLMQ0XxdXlV67Xwn
 yVMNMgHMemJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5QSVEACIG5pnFarfdyFSZFgTS6Hq43MOF7mpu3mQw+KHB4xWRGlpJjkKfF9G5/SlbLDfSFACx34
 IZS2eKyqJK1sxVv/3iJdErRsK1Vh/lRyY9q5fpuM0Silp9bRbhltnwHPRLsRLS3TEqmG6nkunCh
 nu4pxcf8BZFm1tnF8Hu+cTwOD44XJl1XzPzxNZeaqcKDBukzzvDTMeYyJIKsRd1zA1LgyTT2KRJ
 dwoGaR/Mn9cZ/6ZR58Ed2PQGLPnECtsRnt/IFpvmrjEVYg5DQGA/udLYsLJs+k+avIb01plTVq1
 SJtfbWTvtOsu449RGsaggnH5nfWjRXlrvaRyGlMWCDwLImOKNSuSSn5jQ9g530glSLr28H4n43L
 U8D1xznzccrW9XeE7iMHeV+A8J/EhSqdJOH3YxGezPR9Tz9K7S6nhEpUfCJ8CN0kQ3WkrK+LXGW
 VsDATsQ/ZFNXMxLfetcroxzYNrzDs3bfR1lNUxaALhGuPixf1hthB6iC7HQRQrkHN1MrGFiv7ci
 QbBkBr67gqdta7qmBv1jVSMAby5vRCgl7s52VunPb71BegTgmvnFfpO4gZk/sudVGQNgXN7v+mn
 6cCuDGKs7X6D7vp0cocQmhZfPcAOWg/bH/x/BDepxh9WVIWlim+XrST2Yo0nnBhI7Tp2+GKLEfd
 v2/lJnOu2kWfP8w==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The only way for a management application to learn which host
> forwarding rules a user mode network backend has is to parse the human
> readable connection table returned by "info usernet" or
> x-query-usernet. The latter is explicitly unstable and meant for
> debugging.
> 
> Add query-netdev-user-hostfwd, which returns the active host forwarding
> rules of all, or of one given, user mode network backend as structured
> NetdevUserHostFwd data.
> 
> Add slirp_find(), which looks up a user mode network backend by netdev
> id and reports errors through the Error API.
> 
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> Message-ID: <20261204-adrianf-netdev-user-hostfwd-v1-11-4b4c3b50290f@siemens.com>
> ---
>  net/slirp.c   | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  qapi/net.json | 51 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 105 insertions(+)
>
> diff --git a/net/slirp.c b/net/slirp.c
> index dac0a5642879..8c853e9abf58 100644
> --- a/net/slirp.c
> +++ b/net/slirp.c
> @@ -1106,6 +1106,60 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
>      return slirp_add_hostfwd_rule(s, fwd, errp);
>  }
>  
> +static SlirpState *slirp_find(const char *id, Error **errp)
> +{
> +    NetClientState *nc = qemu_find_netdev(id);
> +
> +    if (!nc) {
> +        error_setg(errp, "unrecognized netdev id '%s'", id);
> +        return NULL;
> +    }
> +    if (strcmp(nc->model, "user")) {
> +        error_setg(errp, "invalid device specified");
> +        return NULL;
> +    }
> +    return DO_UPCAST(SlirpState, nc, nc);
> +}
> +
> +NetdevUserHostFwdInfoList *qmp_query_netdev_user_hostfwd(const char *id,
> +                                                         Error **errp)
> +{
> +    NetdevUserHostFwdInfoList *head = NULL, **tail = &head;

g_auto of head should work

> +    SlirpState *s;
> +
> +    QTAILQ_FOREACH(s, &slirp_stacks, entry) {
> +        NetdevUserHostFwdInfo *info;
> +        NetdevUserHostFwdList **fwd_tail;
> +        GSList *entry;
> +
> +        if (id && strcmp(id, s->nc.name)) {
> +            continue;
> +        }
> +
> +        info = g_new0(NetdevUserHostFwdInfo, 1);
> +        QAPI_LIST_APPEND(tail, info);
> +        info->id = g_strdup(s->nc.name);
> +        fwd_tail = &info->hostfwd;
> +        for (entry = s->hostfwds; entry; entry = entry->next) {
> +            NetdevUserHostFwd *rule = entry->data;
> +            NetdevUserHostFwdInet *inet = slirp_hostfwd_inet(rule->host);
> +
> +            if (inet && !inet->port) {
> +                error_setg(errp, "Could not determine the assigned host port "
> +                           "for netdev '%s'", s->nc.name);
> +                qapi_free_NetdevUserHostFwdInfoList(head);
> +                return NULL;
> +            }
> +            QAPI_LIST_APPEND(fwd_tail, QAPI_CLONE(NetdevUserHostFwd, rule));
> +        }
> +    }
> +
> +    if (id && !head && !slirp_find(id, errp)) {
> +        return NULL;
> +    }

Maybe you should check the id before building the list

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


