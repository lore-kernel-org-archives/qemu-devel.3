Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E931606A684
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dupond.be header.i=@dupond.be header.a=rsa-sha256 header.s=dkim header.b=ACzaEJwW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd6nr-0003v3-J0; Mon, 14 Dec 2026 09:13:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jean-louis@dupond.be>)
 id 1xd6np-0003uC-JH; Mon, 14 Dec 2026 09:13:21 -0500
Received: from apollo.dupie.be ([51.159.20.238])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jean-louis@dupond.be>)
 id 1xd6nm-0007wO-Gm; Mon, 14 Dec 2026 09:13:21 -0500
Received: from [IPV6:2a02:a03f:faf8:2701:d5d4:b41a:3175:be85] (unknown
 [IPv6:2a02:a03f:faf8:2701:d5d4:b41a:3175:be85])
 by apollo.dupie.be (Postfix) with ESMTPSA id E8D9A1520CD3;
 Mon, 14 Dec 2026 15:13:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dupond.be; s=dkim;
 t=1797257593;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pFD7T4ZtUV1pvtE8aL/gHVBkteO042/9ViZg0RrwEdI=;
 b=ACzaEJwWGz8Oi1JaS9irZbbj3yBCwv9004p/Hql6mTOzBHNXJexQE0XVA9loiHGqr1+57I
 5xaRk7wDODpX9kxFTZIny4sLUrZcbG7bCdArkXOFshbmb4JF7FmfyGG7BIsj6NiiS2O0lA
 vijL6oxtyCkPoD9y0ILzqSvet1G+KQCqHtKxpp8QphJntoPQZckXr+6LFcsqmQNt0R0p4b
 dKLyuniIn2dBTNfULgNwa4GxaRktmypsxH4K58OEFGZswqFQ97382Ql11LgkKhTODpt5Cv
 o5FKODYAP5g2+Dvv4z3aMr4JzYmZ81i/MCPierxgu8j/1F70xkESwv1HrYorWg==
Message-ID: <6967e5a2-3c07-467a-b301-512e874c152d@dupond.be>
Date: Mon, 14 Dec 2026 15:13:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] block: add bdrv_open_backing_chain_until
To: Kevin Wolf <kwolf@redhat.com>
Cc: qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 John Snow <jsnow@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Hanna Reitz <hreitz@redhat.com>, Fiona Ebner <f.ebner@proxmox.com>,
 qemu-block@nongnu.org
References: <20260915140444.1223798-1-jean-louis@dupond.be>
 <20260915140444.1223798-2-jean-louis@dupond.be> <auTTFW6aKUds7qHQ@redhat.com>
Content-Language: en-US, en-GB, nl-BE
From: Jean-Louis Dupond <jean-louis@dupond.be>
In-Reply-To: <auTTFW6aKUds7qHQ@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=51.159.20.238; envelope-from=jean-louis@dupond.be;
 helo=apollo.dupie.be
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review!
Finally found some time to work on it further :)

I'll post a v3.

On 30/10/2026 18:25, Kevin Wolf wrote:
> Am 15.09.2026 um 16:04 hat Jean-Louis Dupond geschrieben:
>> Add a new function called bdrv_open_backing_chain_until.
>> This is used to open a block up until a specified backing chain.
>>
>> Modified bdrv_open_inherit to accept a new arg
>> 'open_backing_recursively' to force to not open the next backing.
>> Adjusting all references to keep the existing behaviour.
>>
>> Signed-off-by: Jean-Louis Dupond <jean-louis@dupond.be>
> Do you actually have a use case where limiting the backing chain is a
> requirement? It looks a bit like premature optimisation, because for
> running a VM, you'll open the whole chain anyway, so it can't be
> unworkably long.
Well the idea was to only open the images involved in the merge.
But since the next commit adds passing a base_bs to qcow2_measure, this 
is in fact not needed anymore.
The only advantage with this is that you can measure without having the 
whole chain (the unused parts) available.
But yea, we might not needing that anyway...

>> diff --git a/block.c b/block.c
>> index f0a6042e61..9763137d8c 100644
>> --- a/block.c
>> +++ b/block.c
>> @@ -83,6 +83,7 @@ static QLIST_HEAD(, BlockDriver) bdrv_drivers =
>>   static BlockDriverState *bdrv_open_inherit(const char *filename,
>>                                              const char *reference,
>>                                              QDict *options, int flags,
>> +                                           bool open_backing_recursively,
>>                                              BlockDriverState *parent,
>>                                              const BdrvChildClass *child_class,
>>                                              BdrvChildRole child_role,
> bdrv_open_inherit() already has too many parameters. Can't you just pass
> BDRV_O_NO_BACKING instead of adding a new one?
No, because bdrv_inherited_options strips that flag. So we loose it.
But anyway, if we will drop this patch, non-discussion now :)
>> @@ -3733,6 +3735,54 @@ free_exit:
>>       return ret;
>>   }
>>   
>> +int
>> +bdrv_open_backing_chain_until(BlockDriverState *top_bs,
>> +                              const char *base_filename,
>> +                              Error **errp)
>> +{
>> +    BlockDriverState *curr = top_bs;
>> +    int ret;
>> +
>> +    GLOBAL_STATE_CODE();
>> +
>> +    if (!base_filename) {
>> +        return 0;
>> +    }
>> +
>> +    if (bdrv_find_backing_image(top_bs, base_filename)) {
>> +        return 0;
>> +    }
>> +
>> +    while (true) {
>> +        QDict *options = qdict_clone_shallow(curr->options);
>> +
>> +        ret = bdrv_open_backing_file(curr, options, false, "backing", errp);
>> +        qobject_unref(options);
> Does this actually do anything? I don't think curr->options can contain
> "backing" options when you opened it without backing files. It would
> already fail during the initial open because bdrv_open_backing_file()
> doesn't absorb the options, so they are considered unknown:
>
> $ ./qemu-img info --image-opts driver=qcow2,file.filename=/tmp/overlay.qcow2,backing=foo
> qemu-img: Could not open 'driver=qcow2,file.filename=/tmp/overlay.qcow2,backing=foo': Block format 'qcow2' does not support the option 'backing'
>
> (Using 'qemu-img info' as an example that uses BDRV_O_NO_BACKING.)
>
> In your specific 'qemu-img measure' implementation, it seems even
> impossible to specify backing file options in the BDRV_O_NO_BACKING case
> in the first place because --image-opts disables the partial loading.
> Which might actually be another reason not to do the partial opening at
> all because it's inconsistent behaviour.
>
>> +        if (ret < 0) {
>> +            return ret;
>> +        }
>> +
>> +        bdrv_graph_rdlock_main_loop();
>> +        if (!curr->backing) {
>> +            bdrv_graph_rdunlock_main_loop();
>> +            error_setg(errp,
>> +                       "Did not find '%s' in the backing chain of '%s'",
>> +                       base_filename, top_bs->filename);
>> +            return -ENOENT;
>> +        }
>> +        bdrv_graph_rdunlock_main_loop();
>> +
>> +        if (bdrv_find_backing_image(curr, base_filename)) {
>> +            return 0;
>> +        }
>> +
>> +        /* Switch to the next layer */
>> +        bdrv_graph_rdlock_main_loop();
>> +        curr = curr->backing->bs;
>> +        bdrv_graph_rdunlock_main_loop();
>> +    }
>> +}
> Kevin


Jean-Louis


