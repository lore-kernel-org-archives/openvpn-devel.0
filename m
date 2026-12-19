Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513F2606A690
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UGFGI3WO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EcgInHx7;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CiRRNNeo;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=emdhbj+t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v4kHeabPKPo9S3tkM4Kp0IP8yfHD8TqTaigFoaLi5y8=; b=UGFGI3WOScoO3fG4z50T+I6uYp
	3p6BsQbwhCSjn6+Sa5x+ww865kK4xd6NSsk2Q33+pQCa7wsXgISoaprswfY0+B+STebWik+/By9HP
	+OvmfGfe+NIf5jM5ifHCFH2ButsP5JJ6vunjxijASIpDdeswllE3SJOlnoTQik7C6fX0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xetCS-000000001LJ-1eyt;
	Sat, 19 Dec 2026 12:06:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xetCQ-000000001L5-3a9G
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:06:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=t1fBlJV3ZTRVDxa2iuK8MYNT23vhQYJC9hBhS3wp/m4=; b=EcgInHx72W7g076gx7HD8lbvow
 inCe9fwiGO7xRyWXtl4R2rNOLbi1KgeMHCfg8ivr5tYVbUNVqhcXA9V0o6svg60jWzn5/R9I/4M3u
 7vKwM/48KTOEbrkVSIlGBD1JPERv6X8CKpE6yYQM/VRjOf4eZYaMgmgd19YpBmaQJoVc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=t1fBlJV3ZTRVDxa2iuK8MYNT23vhQYJC9hBhS3wp/m4=; b=CiRRNNeoWAuRuti+bVUXbKK5Ei
 mzGbijphe5Jg7Q0jZMmqK5gGQDKDV7KFsTlNsSqpPQRuPTRPQJWyXO+KEoH6h+r8QwcuuvP2rb1rD
 r1Iahv244As2guh2toN/hBiMooidDi5DDFDVzv0k3iOxSFlARpYJU4GQCdjjXITyR3xc=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xetCP-000000000zD-16eM for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:06:06 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso22367045e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 04:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797681959; x=1798286759; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t1fBlJV3ZTRVDxa2iuK8MYNT23vhQYJC9hBhS3wp/m4=;
 b=emdhbj+tKNLfbU0IPJ0RleAS2ZlhGn8gBVEPsZob4QRU4XbwvxJaAx0cKWyywLjL5s
 poXpN+bAItuJnoT4Z4pJak1RdZHsrecRpslyvKnzyTkAjDLee/6ed7mKvDty6+KGnTUz
 cq8HTPRc4Etyd/d6OE4LvZIKRtkX9yL2cCV37PVP+PfvU8QuXtWMevuv2zylOVpsnXYK
 oalP5GipyROdyqR5RMgZ67XrFc50Wx4fdjTf6lDV/sQnWndoCD83UxJ4OVni9sYG1LXv
 eC/csraTI3248byv0an9tvPoRv94cByOBuOX5HxbU/d9GRVHy1KvqOy5fQ7VhnGOVbY4
 mqJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797681959; x=1798286759;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=t1fBlJV3ZTRVDxa2iuK8MYNT23vhQYJC9hBhS3wp/m4=;
 b=s3f3wYe2qAzfQykn9ZkH7M8YzZiKPJOEByqixEfxvll4Ppxmiw6+kbBSH7p5HNwejJ
 nXRRGRUpEbOd4tR7ldn73O1a1TsYjhHgSJFG4fgyX+4nKeStuFsA3prSCMTyPbdJmbQQ
 rZVFRiQ066cW8mp6diohbQVu94VcwJjnvHRvPyDqH5TH1qwLXGa+LhfMfTd/FY/NDnFN
 Y6+xsSy14hw/I4W/rnkbYBC6NK7iiRJr40XiiTT4Kn4GRdbYpUO5RPh/Sn7ZwWXKFa9a
 ck1PeaRzm2s3zC8pGdbNbRxTr3ws/VQ6fnJqO7aL29SXL65qxLUGv8/kUVoWYgJxQX6T
 +qNQ==
X-Gm-Message-State: AB4q+uGsSdiCgR58EZZY09dKd3fmpyO2Y8E5kNHGgooKy+r4L1yWDE3b
 rGzTyDSSCWe/XcfsGZ/8bLD9JQmzu66yk5nCCJxTSSPb6dDMuslHksjEPyvKxIRY3VMPl84Cglv
 HJsNsb/p+ECmgdQGQA81AePTznsUccrRpoqJiO6CR1VRUFjEGJUsKXH5NnwByQelE64FR
X-Gm-Gg: AZFdTZeHwu2gnHcUGo2ZAsjxpfmYhzeo9k2vhzb37T5zUUFSfDkeW/kbg2IFqhO+hiL
 IdOpG1u7qCswzyyvMBcPL6P+QSA5QPkrkMcWqKEcJrkdZCjLujaDyGZdM47JJFUNxcDEEvdWjdN
 iamPTr2zXf9yqrt4QO/XyrBPKus4aHhqe+NjgXATbXw+q5+MOgrmaADuRWvIDT0t4Y9JAYZht6n
 CoQHyY83YrDwt5xma6tUBrqXiudhvocbraZShqydB6c/PQsv5VI0DWU5Q9sUzyYxVjVXvFRfHhI
 X7b+gz3NHeo9jrj4jFPv3IVs/ZaHUMAWa2+dKdJJHYxO73DtwK1uZrLM1P5C8WevgzpnLUrSg1q
 l0UwlkRsRs2k1D61YleZVT1vyqYK8RAEbZAWTbpnfzujg2vW+HlrN33MulUEQbdz4uy6c0uuA/L
 HOpteBgHi6VoVTerHMu4iggZhrwxgHnP2HsX53XStcd93ZEmgzWS1uTK3fZNCGp6XF+xeYjBXFg
 pLRJOx3C3zt5Vdg800pwFhiVHnH/HMgKHBDnlFK2hhgDAIgRTIbBVQfhlpxvE5RyhawEOi/ymuA
 ScTmPlvXUlDLHG4cek/519LH6+YlaBi12MHdan2psIpwiZ9b9nP3QBpFCHU3Hf2J2Z73iBo8Ok2
 Zmh5E2IKKoihbIn7KSKpOmfJ3CSeaqLWfd5NHKhq+sFISPPcyA/hQsXJHUXSF4BBdiPSjMr5dTO
 qb4soEeP9+6fuE04yE6JPcg+exNOcfuVoEs4ZmqHPP60VZQoCaFsDJaxGF91U=
X-Received: by 2002:a05:600c:a0b:b0:4bb:e7e2:ad1b with SMTP id
 5b1f17b1804b1-4bdb254b21emr23688495e9.6.1797681958373; 
 Sat, 19 Dec 2026 04:05:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm3209393f8f.23.2026.12.19.04.05.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 04:05:58 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 12:05:57 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5
X-Gerrit-Change-Number: 2433
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2433?usp=email>
X-Gerrit-Commit: 0b84d5174dc370cd1f6d9aa548d9e17f2367ac5e
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 12:05:57 +0000
In-Reply-To: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
References: <gerrit.1797359970000.I3540ad68263f739f8ccbcd919bf2f96215ab35a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU5OTcwMDAwLkkzNTQwYWQ2ODI2M2Y3MzlmOGNjYmNkOTE5YmYyZjk2MjE1YWIzNWE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6c3dd6d99a762b6c06ba8a1c2e1d39dd04eb47dd-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xetCP-000000000zD-16eM
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: warn if
 --hand-window is not larger than --tls-timeout
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7985488397872732207=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7985488397872732207==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gPLFo9L5uwM="; charset=UTF-8

--gPLFo9L5uwM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: R=C4=83zvan Cojocaru=2E

Arne Schwabe=
 has posted comments on this change by R=C4=83zvan Cojocaru=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail )

Change subject: option=
s: warn if --hand-window is not larger than --tls-timeout
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3540ad68263f739f8=
ccbcd919bf2f96215ab35a5
Gerrit-Change-Number: 2433
Gerrit-PatchSet: 2
Gerri=
t-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-Comment-Date: Sat, 19 Dec 2026 12:05:57 +0000
Gerr=
it-HasComments: No
Gerrit-Has-Labels: Yes

--gPLFo9L5uwM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: R=C4=83zvan Cojocaru=2E </p>
<p>Arne Schwabe has post=
ed comments on this change by R=C4=83zvan Cojocaru=2E</p><p>Patch set 2:<sp=
an style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; paddi=
ng: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail">View Change</a=
></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=3Demail">change=
 2433</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2433?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I3540ad68263f739f8ccbcd919bf2f96215ab35a5 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2433 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Sat, 19 Dec 2026 12:05:57 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--gPLFo9L5uwM=--


--===============7985488397872732207==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7985488397872732207==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7985488397872732207==--

